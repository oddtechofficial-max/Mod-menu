--[[
    The Master Kramers - Mod Menu
    Floating button -> menu -> MINIMIZE MENU -> floating button
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = game:GetService("Workspace")
local LP = Players.LocalPlayer

local NAME = "The Master Kramers"
-- Optional: if you upload the logo to Roblox yourself, put the numeric id here.
-- Otherwise the embedded logo below is written to your executor's workspace folder.
local LOGO_ID = ""

-- Embedded logo (128x128 JPG, base64)
local LOGO_B64 = {
    "/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAYEBQYFBAYGBQYHBwYIChAKCgkJChQODwwQFxQYGBcUFhYaHSUfGhsjHBYWICwgIyYnKSopGR8tMC0oMCUoKSj/2wBDAQcHBwoIChMKChMoGhYaKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCj/wAARCACAAIADASIAAhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD5UooooAKKKWgAqzaWc915nkxswjQu5A4UAZyTXQ/D3wZf+M9Z+yWalLeJfMuLgj5Yk/qT0A/wr2DUfDel6Nay6PbhVtUUpI/8TkjHJ7nn8/pW9Kg6ibPMx+ZQwbjG12z58toZZpVjiRnduAoGSa0LjQdShuYYJLKcTzf6tNp3N9BX0d4G+HVpD8R75eLbS47CKe3niQNtjK8OM8bjzyc96k+LviKz0XSzZ+FoY2ldlha5mbzZn3Hnc7ZwMA8DA56VKoSu30RpPNKSjCEfjlsu3r5Lr9x8vm1n3hPKfcTtGBnJzjivb/8AhUkmqafCsam01Ywq21+BIcenfJB/Ee9em/Ca/wDC089tJr0Vpcazx5Mi26rAhxyE/vMPU/gKn+MeqwSeJbWSzlKfZYVAkXjDE54/MVpQp3upI5c0xqpctWjPZ203Z8q+ItCv/D+ovZapbSW9yv8ACw+8PUeorvvgzLcXaavoVuzRi6WKd5c/LEiEhmP4MPxxXuN3pel/FzwVLaXaww67AuYrhQNyyAYVv909CP8AAV4x+zzstPic1pd4AktLiBlPQsBuwP8Avg1xVIcsuVn1OBxHtKarR1/rseq6bpdkbDXLBl8tbO2kkUdScI4fPqSCa8e+FWix+Jb+20y+vporKL5mVTyAeePQZHavRfGO",
    "uwR6lrf2MszRTNazgfxCQZ4x2+bac+p9K8h8N6nPomqSLbHbNtaIlfY9vyrmjOKaT6H0NKhJz9onbmVl+R6zqdlZ6t4o8P8AhzS18uyt7lHCLkhY1JLnHuAfqa67xRqNhbzXzRxNDNEFVCRhlIZwSMeoIP0xXMfD02fh9bjVNZlKXssShi/HkqTlYx6kgZJ+g9a4Pxj4xm13Vbl4wBA0pdPUngZJ7jA4rsjVUNXuyPqkqlbl+zFb92eK0UUUz5EK0YNHvJtJl1KKIvZwyeXIw52nGckenvVaztpbp3WFC7IjSED+6oyT+Ve6fB+xdPh49/GFKLqLxyAjIxtTqPTn9a1o01UlytnBmOLlhKPtYq9mrryO0+Csul+H/htbSN5EVxPG1zOWbBduSCT6BMD86wbGzmudRjvtX3D7ZJmKNhwqMfvEep6+1HhHw7DffEvTtOM0cejurTmzx8rbOfLX2zg49Aa7/wCL6Rx3li0GwywISQOCCCGA/LNd9JKL5bbHy2OnKvT9spfFt31/Uw/ipqmpeHfCekaVpHzX1xEsE0inAVMllUn05NYMHg+HR/Cf9razqCX2p3iEBF5jiDAjj1PJ5/KuM8c+M57nVrWWd/PtY4xCyDjcoOQQfUVb8MahN411Czsbhng0yGRBcSL1YZ4jX/ab9Bk9qzvHnaW50unVeGi5Kysrvqkv6+Z2Hh7wibf4U6DqV5kPcymUoRgqrMQpz7rtriPGGsTm4msZ3O4qNsjNycdc+/SvYvjh4z0vRtHstKtWjzEm7Yn3UG3agGPQc/lXzzJY6n4puFntkJj7O3b3rKrVagoLc9DB4GFTFSrv4Vb7+tj0z4DeIE0/Wna6YhEDEnPUZH9ax9M8D+JNFuv+EmvLaTTT5jSwwScSzBicgr/CpDEc+vSrXgXwHqltfQXcNyGZWWQBULISDkZ46V3XibR/F2ooBeaxCevyPCUJ/pXnTjKe6PssLXpUX7s1Y8j1m0mh1fWVulZLpJhLJCvoVXBx35YHNYGjW02peJrW3gXbcXNwI0H+0xxXpfxMstQvPFeu61Fp/l213CM5YSMcKi5IB68Z9sZrzjSr99O8RWl1AGaW3uI7hTwWLAg8Y9cdK4uXllZn1UcQq1KNSnbvp33O2n8KX1vdpa69fG1t3cKxcFjj1x1xXdRfCXw9qunuNA1uOW+SPIfdn5s/xL1Cn6Zr0/xbBonivwlFe3DLGLuLfay5G8E8hc9vcdsH0rwvRb9tG8QWQSeOSaK8VUuJG2jBOPnI5K+teioxickMTWx9NzpvklHpbQ+b6KKKo+NN/wAB30OneLtLuLoqtsJgkxboEb5WJ9sMTX0x8N7LS9CXxN4QvZBD9ola4gib+FsBXVT3AIVvpn0zXzF4V0C78Q6i1rZ7QUjaWRm6Kg6mvbviPoms2un+DmS4hvdXljSKHULBi0VzsGFO4gfvFUAN6gVvRmlozysxoOVpxe+j7eV/66lHxJqF34Y1qwvz+7ms",
    "pt28Hll6HH1BrM8S+MdR1qR2jinuI1Aw45AwMcY7VDeR6t4m1K3s9fmWJRhQxP8AriOAB+le7va2XhLwRo9jpFhaXOvakyhDIgcKTxjGR7j8zzW9WtyKUnojzMBl0sVUp0IRUp69bK1/69D5Pkg1HVbgx29rNI3QhUJ5rpdIi8T6OkFvbWohJJ2D/aPGT716p4hN5DrmxbcaXq9q4DJFLtj34z0HUN79PSvXvDNvoXxJ8Kq99ZxW2pqdlyI1CurjjI+uP51yUa8JNtXue/mWVYnDqMJKLjpo+vo9j5z0T4P+JvFqSXl1cCSTkqkbBjx25OBVjwt4Y8R+Hru6hvrEyWtk+6QbScjs23uPr0rptR0ybwd4qlsnvnaI3DiG6ikKyKB3JHoeK9I8Pa5qt5qXhy/urbzNNv0WxnuJCu65kOcMQOmABz3OazniKd3F7nbh8mxk6Ua8bcj3TsraX07vT5l3wR4u05LCNZTGuFyWJGAB1yfQfgBXNeK/iDqHiu9fTfBSiCzQ4fUXj3NIf+makYA9yMn2rlfi3otrbfEO10myuhHY3a+bPBGwXJB6Hnp/hXT3vjfw34V8M3tn4Te0/taC2LiacFYkbIHBxl3yeFAxnqcVMrq93oddGVOUVyLXt0XT5nmnxJjjsbm3sdRvZrzV5NpmZmOyAADqo6ucD6fjx5hqVwTevPuCu6hmCrjBxWtf3MkiWV9cPPJLJvkmkk+Yu5dsnPcketZHiKOe2uEEibUlTKHg8g4IB9P61wL35M+nqWw1CKcrv/gfl0PV/wC37mazW1tm8jykRzGrFsh0Bzk9iR2rG1B1mt96eWpY4YSDv34rL0e01ae+0kRwyl7yyGxjHy4QlcL64x+laGo+HddRjvtbknPQJipVWcJWlqj3MJKjOldNJ3PFMUEYp4U5xT2TivSufmKg2jqvhh4oXwt4iW4mQSWkyGGZD/Epr3vwhokZ8VaTqmgahKvhnUXb7XaySb44pTGwR8YwCHK/NwefrXzJYaXeag5SwtZrhx2jQtiup8I+Jdb8Gan9mna7toifnt5AV4PsfWmpWd0KdHni4SWjO6+MkUujeN9M0yEostsGmLDoecAH8jWh438cWupaXpU1rcEX1uVV1QlSpUdRjpzmurvdK8N/Es22pazM1pqghWIXVu+Q4Gcbl9ea4bxh8INU0eKe90i4F7aLyHZSCwp16ntW77MzyzCf2dGHIvehez9WUbXW5by7E0rO7s293dyzOfUk132ieMItEsr2WAyi5mAAjU7VPHJJ65PtivD7VtbtJNot48jjDHFX31PWdu17K3J7fMawjDk1ieniMW8Tf2yu2dH4h1a61LVxdzORIMFVU8AegrV0nxbeaUbO5t5XAtJfMiilJaNH56L075rgHm1o/N9mtwfqaqtd65L+7FmZAOyrkVlUo8zUkelgM1lQpSpyWku6udyq3Wqa/a30sn2u9mlbfIwG4seh/A13H7TmgWekaboep2qLFNdv",
    "++j4BDbdxOPzFc98JNJl0VZPE/i1GtdOtTuijk6yN7Cp9Z1O1+NXjTUZHvGtxaQCPTrQnhxnLf8AAief/wBVXFOMWpa3OSvUhWq050ly8v8AVjy5HM+kMqB9schZ2P3RkYH0710mpeFLjVvCV54ktUjgFjKGkVzlnjbYgKgcf6xXyeMhu9Y2qeHtY0e21CC4sbtIFdXjdoWwxUkcH6MT+Fe0fCzSrzxd8NrKwtZY/KlaWyumBO6NEnSce+4qZVGOhdc1nTg09DvxeIjKGvQw9MvLaPSfCl/bToscOqTWJ8vaAu9o5Qjsfuj5n4HXAr3O90PSNDWG+1S5RlKlgJFJ3HHAA9uteS6P4RSfwFr+jS29zFqGgavHfOso+aZVMibkOepj/AMB61sfELXPt2pwRa2s8dvHbyyFEfYY5AGCjoQQSuP+BA1dRqEbvc5cHTqYiq6cZNR697HyQyc5FIw9alyABkcVc0zTZtUuBBZRmR27elaXtucfs+Z2ieq/A2CJoNVeTAKWzFCexwaxdbuG1bwqy6h++nsriNYJz97a2QyZ7jofqKu+FEuPDNvqdvdYSZ7fGM+orHgcXFp9lByZLyPj14NRe+puouMeWR77441g6Rp2mmM7Ej0624XgEmMEn9a85k+KGpXk8Nmkh8kyquD6bhXTfGFgukW6g/dtLdPyhWvFNHXdq0PtKp/UVTV2YKTglY+pNLUX9wxMa5Zic7R611sGhFYCyxKD0+6K5n4fSLNcLkAjNezRIqxrgDpVKNyJ1XCzZ5u/hG9uQzuqRRY+7gbj6D2+tZfjTU9D8HW9qiW9hNehCCbg7ue4GB/Ouh+LHittA8O3hgG5/LKFgOhbgY96+YfFNtNqdxLdJrEDJBHkpKfLdiYhINqknJwRn0q403L4VcwqYqFOzrS5b7aM3/iR4u1vVrBWNxFHDuCiOBSoQMMrjpnOD9Me4rMimx8Y/CVwVBP9lQTbeBvYK5GfqcVa03S11PTZtAvdRtDdxj7XHcKd0e1CUK7s/e4UkdulXPCPha4uviXp9zc3VvNZ6fYohuIxhQiq3Xk881VSjNQcvkYYTMMPLExpc121fZ6o6/8AaHZrCxScKsr6ooxljmLCjkVz37L+rRxHxZpUkkjeXEmpRIh53ITvK+5IT61jftBeLbfXLy1gsj/otqhjjb1964D4Ra9Jo3xKtRFO0aahHJp7OhwVMqlUbn0fYfwrnirSuenVrKdLk6n0xomptqHiuz1Cb7OI/FPhzzX8t8hpIX428D5tknzDsR7Vxnipba/l3GcGfAjZpM4Yrxg8ZyCDzT9F1X7R8MfC+qW0DWsuhXEjNbQEN+73MHQegwec84GDzXIeJmMWv6zsf91LIk6gZ+8y4Y/jtFYYqS5bHsZDSl7Ttf8Ayf8AkeMatZJZ380Eb+bADmKXBG9DyrcgdRXr3wG0qI6RrWpLB9ou4YiIYh1JNeX6s6XVvb3Rb97t8p4wMAEDqPY5NO8PeJ9V8OSt",
    "LpVy8BPXB61pe6scvKqUrs6bxNoniOygGpanHJE11ldjL0A//XWn4X0yO38P2+q3JXC3K549jXrfhjxBYfEPwTZ6T4gljF/KjhJWABDDH+NaWkfCU/8ACES6drF3Hax/afMDkg/KAR/WqiuhhWaT5noeZ/FXXre9skSGQMSEHHtGtea6CR/aiZ/vivXfHPwVnsbMT6ZffbFHzN/s5HGR+HWvIbe1n0vWWgu02yK2a1ijhlq7n058LZQ12nPUivd16Cvmj4X3/lujE5xivfIddh+xK7H5ttOJnVTlY8w+L8SXsctn5gjPmCRCx+UsOx9ua8In8Gw3Ooyfa/3DuPlDdG9wRwfwr1H4wap5qzMr/N2xXgt54u1S1ZUhuCAhJUnnafUUCnpe50UHh1PCE0rXU43S5WOI/ek3DHTsvPfrXp/wYth4g0C50u1lW3mn03ymYL/ES3J9TxXhemS3+ualCSZLi5dgSSc96+iPgfoI8EOLrxDdrDPdfLBBj5mHPb05NN3MoWvdo+ZvGdjqGm6rc6fdtvNu5iztIzg49ayGcW9pDKoEd7azHPXJBGVb8CD+Yru/ivMZvG9+7LjzLliBj/arhNbO3Wp0DAI/ykkkDr1OPTrSRptrc9b+FV9JdT6hpVzfZtNSP2yLzOsTkrvLAcch1JxxwfQ1aslt9Q0/TYbuaG3vIrptIuRJKo2HrC/HUYG0njnPHavJvB+pNYa7ZTCbZLEXhyzYXYwIwfY5YHn+IHtV/wAS3C6hDLq1vMcSFSQvDA5OWYeu8f8Aj1YzhFu0luethcTVhTVSlKzj08tySKOKbSru1WNmeNRMrhcsMEZB9Bgk1h3w2xohQKBXoGrabb6D4/vdNW2M0azFEiMh+aNlz1HOME1wurAibYQQyHaRWEU4y5WeviYwlR549extaVqEkdvayWcpSWI/w9QeP8K9A8T/ABSvYvCVtaJd7rsMCUz0A9a8Vw4Jw2MdCDVeYsXxknPet4x13PGrVWo2aPrHwl4pvPFPgtb/AEi48jX9OhHmJ1WaMAcEd8V4R4i1+817xTNeahDDFOPkZYl2qMe1HgTxVf8AhWVbvSzHIWj2PG3I6YOaxZJ5LjUpbmSMh5GLMAvHNXe+hySjbU9h+H+o7BycHgYr0SfX8Qkb8HGOteDaLdXkOHghkZe/Qf1rp45NdnhV49OndOuQuc1a0RzT+Kx6nqnw8vPEXh5r1piGlXdHGD8xHtXnOnfB2Kz8y/8AGF79isEPyLj53/Cl8V/EDxPcWtlbx28lk9mgRTG2CMe2a4HW/E+veIrmODU724kTOCWzTWhMtUe3+E9Q8A+HMPoMLX16PuvKMAH6V5B8QfGepL8SYtSvLhjHHtwoPCgj0rc0W3sdItFYMMgZJNeTeOtUTU9dmkhIaMYUEd8DFUZG34n1ga1q4vgmBncT6nr1rjtWuBc3ryAhh0z61T3NjGTj0pOtKw7vYerlSCDjHStSzvYY4JklO4Ng7fUHhl+v",
    "Q59qyGooauXTqSpu8T6F+PNvbWHxE07VY44ntryBJWJXcj7Tg9OuVK9K8t8VRLJrFzJbk+VLKZEJYElWAYfzrv8A4m6kL/wdZW0rtNeaLfNYySMBnaYUwGI6kMjjPtXBarKktho8qBjMLbymOMD5HYfyIrlqL3uZH0lKT9kqUzJaDYg9PSqcg3HaBzWpczLGAp++RzWZLIoJI4OM0qbb1ZGMhCGkWWNK0m71e4eOyXLIMnmo7a0ZtQ8icspVtrAkjvXX/BzVINP8YW0l0QImYbiT2r1LRfhZZ3Pi2+uptQsHW4kZ4I/NySCc5x/jWvNbQ4FTUkpHh15o0pZvshkKA9iaxzdXiAqbm4BXgDzG4/WvrHxB4O0PRNMia0SYXAlCSGRMBvp7V8ta4iDWHWPoWx+tOMmZVqUVqJpmnXmpMXdpWQZySx9M1He2vlRu0bOGTrljXtfwu0e3utKeOVVO6Qjn/czXl3jOCOzvr6KLkbsfrV3ucbiluctJdzsu1pGK+m41XNB60lWZBT8AJnJ3Z6Y7UyloAKAcHNJRQB//2Q=="
}

------------------------------------------------------------------
-- Logo loader (needs writefile + getcustomasset; falls back to "TMK" text)
------------------------------------------------------------------
local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function b64dec(data)
    data = data:gsub("[^" .. B64 .. "=]", "")
    return (data:gsub(".", function(x)
        if x == "=" then return "" end
        local r, f = "", (B64:find(x, 1, true) - 1)
        for i = 6, 1, -1 do
            r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0")
        end
        return r
    end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
        if #x ~= 8 then return "" end
        local c = 0
        for i = 1, 8 do
            if x:sub(i, i) == "1" then c = c + 2 ^ (8 - i) end
        end
        return string.char(c)
    end))
end

local function getLogo()
    if LOGO_ID ~= "" then return "rbxassetid://" .. LOGO_ID end
    local ok, asset = pcall(function()
        writefile("TMK_logo.jpg", b64dec(table.concat(LOGO_B64)))
        return (getcustomasset or getsynasset)("TMK_logo.jpg")
    end)
    if ok and asset and asset ~= "" then return asset end
    return nil
end

------------------------------------------------------------------
-- GUI parent: CoreGui first, PlayerGui as plan B
------------------------------------------------------------------
local function destroyOld(parent)
    pcall(function()
        local old = parent:FindFirstChild(NAME)
        if old then old:Destroy() end
    end)
end

local gui = Instance.new("ScreenGui")
gui.Name = NAME
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local okCore = pcall(function()
    local cg = game:GetService("CoreGui")
    destroyOld(cg)
    gui.Parent = cg
end)
if not okCore or not gui.Parent then
    local pg = LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui", 10)
    destroyOld(pg)
    gui.Parent = pg
end

------------------------------------------------------------------
-- State
------------------------------------------------------------------
local S = {
    InfJump = false, ClickTP = false, Wall = false, Speed = false,
    Jump = false, Glide = false, ESP = false, AFK = false, God = false,
}
local speedVal, jumpVal = 32, 100
local origSpeed, origJump = 16, 50
local espColor = Color3.fromRGB(0, 255, 0)

local function char() return LP.Character end
local function hum()
    local c = char()
    return c and c:FindFirstChildOfClass("Humanoid")
end
local function root()
    local c = char()
    return c and c:FindFirstChild("HumanoidRootPart")
end

------------------------------------------------------------------
-- Style (matches the reference menu)
------------------------------------------------------------------
local YELLOW = Color3.fromRGB(255, 221, 0)
local ROWC = Color3.fromRGB(145, 2, 20)   -- OFF (red)
local DARKRED = Color3.fromRGB(105, 0, 14)
local GREEN = Color3.fromRGB(0, 170, 60)  -- ON
local BG = Color3.fromRGB(50, 0, 5)       -- dark lines between rows

local MW, MH, BS = 300, 330, 52 -- menu width/height, floating button size
local HEAD, BOT, ROW = 34, 38, 38

local function viewport()
    local cam = Workspace.CurrentCamera
    return cam and cam.ViewportSize or Vector2.new(800, 400)
end

local function clampPos(x, y, w, h)
    local vp = viewport()
    return math.clamp(x, 0, math.max(0, vp.X - w)), math.clamp(y, 0, math.max(0, vp.Y - h))
end

local function makeDraggable(handle, target, getSize, onClick)
    local dragging, moved = false, false
    local startIn, startPos
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, moved = true, false
            startIn = i.Position
            startPos = Vector2.new(target.Position.X.Offset, target.Position.Y.Offset)
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if not moved and onClick then onClick() end
                end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startIn
            if d.Magnitude > 6 then moved = true end
            if moved then
                local sz = getSize()
                local x, y = clampPos(startPos.X + d.X, startPos.Y + d.Y, sz.X, sz.Y)
                target.Position = UDim2.fromOffset(x, y)
            end
        end
    end)
end

local function styleBtn(b, color)
    b.BackgroundColor3 = color
    b.BorderSizePixel = 0
    b.TextColor3 = YELLOW
    b.Font = Enum.Font.GothamBold
    b.TextSize = 15
    b.AutoButtonColor = false
end

------------------------------------------------------------------
-- Floating button (with the logo)
------------------------------------------------------------------
local btn = Instance.new("TextButton")
btn.Name = "FloatingButton"
btn.Size = UDim2.fromOffset(BS, BS)
btn.Position = UDim2.fromOffset(64, 44) -- under the Roblox chat button
btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
btn.Text = "TMK"
btn.TextColor3 = YELLOW
btn.Font = Enum.Font.GothamBlack
btn.TextSize = 16
btn.AutoButtonColor = false
btn.Parent = gui
Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
local bstroke = Instance.new("UIStroke", btn)
bstroke.Color = Color3.fromRGB(200, 0, 30)
bstroke.Thickness = 2

local logo = getLogo()
if logo then
    btn.Text = ""
    local img = Instance.new("ImageLabel")
    img.BackgroundTransparency = 1
    img.Size = UDim2.fromScale(1, 1)
    img.Image = logo
    img.ScaleType = Enum.ScaleType.Crop
    img.Parent = btn
    Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
end

------------------------------------------------------------------
-- Menu frame
------------------------------------------------------------------
local menu = Instance.new("Frame")
menu.Name = "Menu"
menu.Size = UDim2.fromOffset(MW, MH)
menu.BackgroundColor3 = BG
menu.BorderSizePixel = 0
menu.Active = true
menu.ClipsDescendants = true
menu.Visible = false
menu.Parent = gui

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, HEAD)
header.BackgroundColor3 = Color3.fromRGB(135, 5, 25)
header.BorderSizePixel = 0
header.Text = "THE MASTER KRAMERS"
header.TextColor3 = YELLOW
header.Font = Enum.Font.GothamBlack
header.TextSize = 18
header.Active = true
header.Parent = menu

local listH = MH - HEAD - BOT - 2

local function newList()
    local sf = Instance.new("ScrollingFrame")
    sf.Position = UDim2.fromOffset(0, HEAD + 2)
    sf.Size = UDim2.new(1, 0, 0, listH)
    sf.BackgroundColor3 = BG
    sf.BorderSizePixel = 0
    sf.ScrollBarThickness = 3
    sf.CanvasSize = UDim2.new()
    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sf.Parent = menu
    local l = Instance.new("UIListLayout", sf)
    l.Padding = UDim.new(0, 3)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    return sf
end

local list = newList()   -- main options
local plist = newList()  -- player teleport list
plist.Visible = false

local order = 0
local function nextOrder() order += 1 return order end

------------------------------------------------------------------
-- Feature helpers
------------------------------------------------------------------
local noclipOrig = setmetatable({}, { __mode = "k" })
local espFolder = Instance.new("Folder")
espFolder.Name = "ESP"
espFolder.Parent = gui
local espObjs = {}

local function clearESP(p)
    if espObjs[p] then
        espObjs[p]:Destroy()
        espObjs[p] = nil
    end
end

local function applyESP(p)
    clearESP(p)
    if not S.ESP or p == LP then return end
    local c = p.Character
    if not c then return end
    local h = Instance.new("Highlight")
    h.Adornee = c
    h.FillColor = espColor
    h.OutlineColor = espColor
    h.FillTransparency = 0.5
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    h.Parent = espFolder
    espObjs[p] = h
end

local function setESPColor(c)
    espColor = c
    for _, h in pairs(espObjs) do
        h.FillColor = c
        h.OutlineColor = c
    end
end

local callbacks = {
    Wall = function(on)
        if not on then
            for p, v in pairs(noclipOrig) do
                if p.Parent then p.CanCollide = v end
            end
            table.clear(noclipOrig)
        end
    end,
    Speed = function(on)
        local h = hum()
        if on then
            if h then origSpeed = h.WalkSpeed end
        elseif h then
            h.WalkSpeed = origSpeed
        end
    end,
    Jump = function(on)
        local h = hum()
        if on then
            if h then origJump = h.JumpPower end
        elseif h then
            h.UseJumpPower = true
            h.JumpPower = origJump
        end
    end,
    ESP = function(on)
        for _, p in ipairs(Players:GetPlayers()) do
            if on then applyESP(p) else clearESP(p) end
        end
    end,
}

local function flash(b, back)
    b.BackgroundColor3 = GREEN
    task.delay(0.15, function() b.BackgroundColor3 = back end)
end

------------------------------------------------------------------
-- Toggle rows (red = OFF, green = ON)
------------------------------------------------------------------
local function makeToggle(label, key)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, ROW)
    b.LayoutOrder = nextOrder()
    styleBtn(b, S[key] and GREEN or ROWC)
    b.Text = label .. ": " .. (S[key] and "ON" or "OFF")
    b.Parent = list
    b.MouseButton1Click:Connect(function()
        S[key] = not S[key]
        b.BackgroundColor3 = S[key] and GREEN or ROWC
        b.Text = label .. ": " .. (S[key] and "ON" or "OFF")
        if callbacks[key] then callbacks[key](S[key]) end
    end)
end

makeToggle("INFINITE JUMP", "InfJump")
makeToggle("CLICK TELEPORT", "ClickTP")
makeToggle("WALLHACK", "Wall")
makeToggle("SPEED", "Speed")
makeToggle("JUMP POWER", "Jump")
makeToggle("GLIDE", "Glide")
makeToggle("PLAYER ESP", "ESP")
makeToggle("ANTI-AFK", "AFK")
makeToggle("GOD MODE", "God")

------------------------------------------------------------------
-- Bottom of the list: speed / jump adjust, ESP color, player teleport
------------------------------------------------------------------
local function makeStepper(title, get, set, minV, maxV, step)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, ROW)
    row.BackgroundColor3 = ROWC
    row.BorderSizePixel = 0
    row.LayoutOrder = nextOrder()
    row.Parent = list

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.fromScale(1, 1)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = YELLOW
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 15
    lbl.Text = title .. ": " .. get()
    lbl.Parent = row

    local function mk(txt, left)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0, 64, 1, 0)
        b.Position = left and UDim2.new(0, 0, 0, 0) or UDim2.new(1, -64, 0, 0)
        styleBtn(b, DARKRED)
        b.TextSize = 24
        b.Text = txt
        b.Parent = row
        return b
    end
    local minus, plus = mk("-", true), mk("+", false)
    minus.MouseButton1Click:Connect(function()
        set(math.clamp(get() - step, minV, maxV))
        lbl.Text = title .. ": " .. get()
        flash(minus, DARKRED)
    end)
    plus.MouseButton1Click:Connect(function()
        set(math.clamp(get() + step, minV, maxV))
        lbl.Text = title .. ": " .. get()
        flash(plus, DARKRED)
    end)
end

makeStepper("SPEED VALUE", function() return speedVal end, function(v) speedVal = v end, 16, 200, 4)
makeStepper("JUMP VALUE", function() return jumpVal end, function(v) jumpVal = v end, 50, 300, 10)

-- ESP color row
do
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, ROW)
    row.BackgroundColor3 = ROWC
    row.BorderSizePixel = 0
    row.LayoutOrder = nextOrder()
    row.Parent = list

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.fromOffset(72, ROW)
    lbl.Position = UDim2.fromOffset(4, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "ESP COLOR"
    lbl.TextColor3 = YELLOW
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.Parent = row

    local palette = {
        Color3.fromRGB(0, 255, 0), Color3.fromRGB(255, 0, 0), Color3.fromRGB(0, 120, 255),
        Color3.fromRGB(255, 255, 0), Color3.fromRGB(170, 0, 255), Color3.fromRGB(255, 140, 0),
        Color3.fromRGB(0, 255, 255), Color3.fromRGB(255, 255, 255),
    }
    local strokes = {}
    for idx, col in ipairs(palette) do
        local s = Instance.new("TextButton")
        s.Size = UDim2.fromOffset(24, 24)
        s.Position = UDim2.fromOffset(78 + (idx - 1) * 27, (ROW - 24) / 2)
        s.BackgroundColor3 = col
        s.BorderSizePixel = 0
        s.Text = ""
        s.AutoButtonColor = false
        s.Parent = row
        local st = Instance.new("UIStroke", s)
        st.Thickness = (idx == 1) and 2 or 1
        st.Color = (idx == 1) and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
        strokes[idx] = st
        s.MouseButton1Click:Connect(function()
            setESPColor(col)
            for j, o in ipairs(strokes) do
                o.Thickness = (j == idx) and 2 or 1
                o.Color = (j == idx) and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
            end
        end)
    end
end

-- Player teleport option (opens the player list)
local ptBtn = Instance.new("TextButton")
ptBtn.Size = UDim2.new(1, 0, 0, ROW)
ptBtn.LayoutOrder = nextOrder()
styleBtn(ptBtn, ROWC)
ptBtn.Text = "PLAYER TELEPORT"
ptBtn.Parent = list

------------------------------------------------------------------
-- Player teleport list
------------------------------------------------------------------
local backBtn = Instance.new("TextButton")
backBtn.Name = "Back"
backBtn.Size = UDim2.new(1, 0, 0, ROW)
backBtn.LayoutOrder = 0
styleBtn(backBtn, DARKRED)
backBtn.Text = "< BACK"
backBtn.Parent = plist

local function refreshPlayers()
    for _, c in ipairs(plist:GetChildren()) do
        if c:IsA("TextButton") and c.Name ~= "Back" then c:Destroy() end
    end
    local n = 0
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            n += 1
            local b = Instance.new("TextButton")
            b.Name = "P_" .. p.Name
            b.Size = UDim2.new(1, 0, 0, ROW)
            b.LayoutOrder = n
            styleBtn(b, ROWC)
            b.TextTruncate = Enum.TextTruncate.AtEnd
            b.Text = (p.DisplayName == p.Name) and p.Name or (p.DisplayName .. " (@" .. p.Name .. ")")
            b.Parent = plist
            b.MouseButton1Click:Connect(function()
                local t = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                local r = root()
                if t and r then
                    r.CFrame = t.CFrame * CFrame.new(0, 0, 4)
                end
                flash(b, ROWC)
            end)
        end
    end
    if n == 0 then
        local b = Instance.new("TextButton")
        b.Name = "None"
        b.Size = UDim2.new(1, 0, 0, ROW)
        b.LayoutOrder = 1
        styleBtn(b, ROWC)
        b.Text = "NO OTHER PLAYERS"
        b.Parent = plist
    end
end

ptBtn.MouseButton1Click:Connect(function()
    refreshPlayers()
    list.Visible = false
    plist.Visible = true
    plist.CanvasPosition = Vector2.new(0, 0)
end)
backBtn.MouseButton1Click:Connect(function()
    plist.Visible = false
    list.Visible = true
end)

------------------------------------------------------------------
-- Bottom bar: MINIMIZE MENU
------------------------------------------------------------------
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(1, 0, 0, BOT)
minimize.Position = UDim2.new(0, 0, 1, -BOT)
minimize.BackgroundColor3 = Color3.fromRGB(110, 30, 200)
minimize.BorderSizePixel = 0
minimize.Text = "MINIMIZE MENU"
minimize.TextColor3 = YELLOW
minimize.Font = Enum.Font.GothamBlack
minimize.TextSize = 16
minimize.TextXAlignment = Enum.TextXAlignment.Right
minimize.AutoButtonColor = false
minimize.Parent = menu
local pad = Instance.new("UIPadding", minimize)
pad.PaddingRight = UDim.new(0, 12)
local grad = Instance.new("UIGradient", minimize)
grad.Color = ColorSequence.new(Color3.fromRGB(150, 30, 190), Color3.fromRGB(70, 20, 210))

------------------------------------------------------------------
-- Open / minimize (position is carried over, always on screen)
------------------------------------------------------------------
local function openMenu()
    local x, y = clampPos(btn.Position.X.Offset, btn.Position.Y.Offset, MW, MH)
    menu.Position = UDim2.fromOffset(x, y)
    btn.Visible = false
    menu.Visible = true
end

local function closeMenu()
    local x, y = clampPos(menu.Position.X.Offset, menu.Position.Y.Offset, BS, BS)
    btn.Position = UDim2.fromOffset(x, y)
    menu.Visible = false
    btn.Visible = true
end

makeDraggable(btn, btn, function() return Vector2.new(BS, BS) end, openMenu)
makeDraggable(header, menu, function() return Vector2.new(MW, MH) end, nil)
minimize.MouseButton1Click:Connect(closeMenu)

------------------------------------------------------------------
-- Feature loops (keep running while the menu is minimized)
------------------------------------------------------------------
RunService.Heartbeat:Connect(function()
    local h, r = hum(), root()
    if not h then return end
    if S.Speed then h.WalkSpeed = speedVal end
    if S.Jump then
        h.UseJumpPower = true
        h.JumpPower = jumpVal
    end
    if S.Glide and r and h:GetState() == Enum.HumanoidStateType.Freefall then
        local v = r.AssemblyLinearVelocity
        if v.Y < -4 then r.AssemblyLinearVelocity = Vector3.new(v.X, -4, v.Z) end
    end
    if S.God and h.Health > 0 and h.Health < h.MaxHealth then
        h.Health = h.MaxHealth
    end
end)

RunService.Stepped:Connect(function()
    if not S.Wall then return end
    local c = char()
    if not c then return end
    for _, p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") then
            if noclipOrig[p] == nil then noclipOrig[p] = p.CanCollide end
            p.CanCollide = false
        end
    end
end)

UIS.JumpRequest:Connect(function()
    if S.InfJump then
        local h = hum()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- Click teleport (tap/click on the world)
local tapStart = {}
UIS.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        tapStart[i] = { pos = i.Position, t = tick() }
    end
end)
UIS.InputEnded:Connect(function(i)
    local s = tapStart[i]
    tapStart[i] = nil
    if not s or not S.ClickTP then return end
    if (i.Position - s.pos).Magnitude > 12 or tick() - s.t > 0.35 then return end
    local cam, r = Workspace.CurrentCamera, root()
    if not (cam and r) then return end
    local ray = cam:ScreenPointToRay(i.Position.X, i.Position.Y)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { char() }
    local res = Workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
    if res then
        r.CFrame = CFrame.new(res.Position + Vector3.new(0, 4, 0)) * (r.CFrame - r.CFrame.Position)
    end
end)

-- Player ESP + player list hooks
local function hookPlayer(p)
    p.CharacterAdded:Connect(function()
        task.wait(0.3)
        applyESP(p)
    end)
    if p.Character then applyESP(p) end
end
for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LP then hookPlayer(p) end
end
Players.PlayerAdded:Connect(function(p)
    hookPlayer(p)
    if plist.Visible then task.delay(0.2, refreshPlayers) end
end)
Players.PlayerRemoving:Connect(function(p)
    clearESP(p)
    if plist.Visible then task.delay(0.2, refreshPlayers) end
end)

-- Anti-AFK
LP.Idled:Connect(function()
    if S.AFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)

-- God mode: restore health the moment it changes
local function hookGod(c)
    local h = c:WaitForChild("Humanoid", 10)
    if not h then return end
    h.HealthChanged:Connect(function()
        if S.God and h.Health > 0 and h.Health < h.MaxHealth then
            h.Health = h.MaxHealth
        end
    end)
end
if LP.Character then task.spawn(hookGod, LP.Character) end
LP.CharacterAdded:Connect(hookGod)
