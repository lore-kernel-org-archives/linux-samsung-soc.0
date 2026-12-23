Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798031565;
	b=tQn4glwbJcljCwqf3nH4y6qNbqiTaKLr9kqlTF+izT8co9sN3pM8U2NO1+qgZCzxtvtS
	 +FnrJv9ff9m6085RJk49RfkRDXCm9EktkGjKFVA4fdUX1AAAR3DtuthlWDYfrNwsNwDlu
	 LKQ/1YFbLJfl9KcsWDugCvVfvfSxcWZ9VtGWqTqyj6BVByQKlh75b4x0LMUFZH2SbmEZW
	 yCHrVDrRuE76JIKMI76VgOMk1MWf13vwX/7297YOMBajNq6PptfeZ37/27TqQpwRIxP8W
	 5sEN2JW0WO0ttMc01FdvjSgmH1+D+lAX6Gujs6O+Geh+Cfl/7X/w+pmOr9/2CPGju4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
	b=3amVwCsCfXN4uIntOEIKs6MaB0Q1gnSGr0vXHd6RSBTeYmagTyYJ+dYbKRLLLnEezMFP
	 LTcfK1rtcGhcNgVg+IzFOxOqJrcp7srlMg/QjW4w5YQYqOlSfCB6gOjD7Zuz4ZPQpFlQW
	 nk/Zk12NQd09QeGA99PtE1cPJ7H1pmImFGxNnM3+8vS27wLk0MQP1cO8oLHeAA4Nsk8DM
	 pPBEjJl79o+pf9yanuJQgcwRktlKxjkjnMP2JyHn+bb5cLUkFONKA7lAnW96KFPidx3Ar
	 veuglvn/977dgj2LwADVFjjC78FuCNopvX0+AKtTaTaJ4IRErf4YczNZZiYiVGCkXBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqcakzj2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F34606A333
	for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 13:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F34606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqcakzj2
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-86656924352so432771a34.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 05:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798031564; cv=none;
        d=google.com; s=arc-20260327;
        b=Ws5f0mEELmYu9PGoJEqw0rkN0odmIjg6aOpQ7XtWIo0/H2LiJD4udAJxiRJSGQglGv
         Fh5L+dWuKjJpszgFAv+iwIDoUYsS3aikj9TNjAD/f7pmt5LmkxJQ4/PALcNkLXaXXRwK
         YY0pgXN0hQEHn0mAhynCIjVDljQ977nPb8Q4gpsDfGvCqILSE90srmeDJB50CsKNvI5y
         4x7nRxwJKXQEQyvpchgYU5G/e2/Ash7thTpZte1TjQ0vMqbvZgOXLYzyk0KWG5mNEZRJ
         CRs9XHQHCAOW6yXtexhqtM7s+k58nZAUKdKK/J6UXlSIlTcfod4q8lmQQc3RC3syPVv/
         eU7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        fh=lZNTofbqVHc+/FNtluQXbTcHoWjIPIMnFcq62Gipkes=;
        b=lbRW+TGVA3ILRDjyGknp1wy6q8RmODDPcIe96kdvxLgT+Xrg7uzzpxhggqeHYFMNWI
         F9WLahMp5lZdqUKr4gc9sbh0KrTIaeT5pacDkwlnOWK7eRs+59CkzDaL4z1/ZpS+3Hkg
         p1EVGaN/VjiXieP6tsv1eIaRu7e8sYtoXP/kWlbr29EOjMrhVY2kGTO1nWj0nXc25H6w
         N0Z3LVDcWAfkDbu0HCrzpZLAeC2uf90CGlVzZv/4TwIqvPuRlhP2Hg1NyxXUKWmzqrof
         JxYp7Vpd+7FNZnb1D1Ch7FxhHobRKyCPbZEWpx3FuNCztXKSnBmbmDxvWe8A1z536wmc
         eQ6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031564; x=1798636364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=Nqcakzj2/1i3cGG+ShCdL/Uw0rc2U7mcV2xRGHeKcY2Db53mrD+JZPDm5QkEFkZLvs
         hVimrCaMk4kgQ6t0uhiyd1SfIYHqcWEX29IAOr/w7n70PK1lVa4DHNCef7ytv2cfOBp7
         x4M4TT4ZEiggTQihcutFWw6vn5a/i0L1OfoHUJbG2iG3aNJ8utdBKBG46Go8feEM/UqE
         TOAHuon+WhDmt6qFcpohbrok7TBSoEicF4biSoAkXYd6ufcIjftqVLuWySmVl4GEZtKO
         1NEYG0yVZLZBTFI/CG7tZ4JzEAzqncv4NtgunGx4cMhYeHVMbiYCfpMsJ392k6YnW3sj
         wmXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031564; x=1798636364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsIM0YFBg1Dj3PbhJJV1cU1O+66S4DqJUFi0I58XAgM=;
        b=NNiwg/+BHqbuTgsi8WIwBnaaiKneVbf7Z75hV3pUkdk2Z5YtDmKHafyITLolNzhptY
         h2EdeMv7+bESTAYrGzdAUSNGIDk4ucm4x1Nv/pW0mwA6thVqbtMcn3zda+ZWvVZTOJ6d
         13y5gV2/emMlED4GszwypoYu6Fzqa9TVsLNqOM7wUmV8D41gZh90Xf7K0hk/nwaIM7lL
         OqKZUgdrBaD3Sls7yIh1WN+AVPJBKyG3oYUK2MHT6Qpj2qYp02UxQBtN54eOHPA1p18c
         abG9WSMNJJjRKv4qFiuIZ8lzIOOJUYjMlU2Lb2iIwhXUiV5YrsMp+JxOav2TDhG7ANei
         MgrA==
X-Forwarded-Encrypted: i=1; AL+hErGuOA63SLZcYozkP7M1rTT4NS1hAwmQteC3aj0hZxYVbDJ8F7344fYBmD4gvoOwg0h248e9v+ODy3A5qwYSdGH6OA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzbRE9jaoMNR5g0O8F78pBJfU2H6KKt8hVY54tTZi4gN/kIRHJ
	tjXy78/+0mD9yyxwFOJmOMAq2/dqmAi6HYxifBGY/JWX30vVy7NME35ZWVAb5S/w5N4JjEyMl6m
	zYUbqC7LPVGrS8kTtX+2zedqIPMIPfPs=
X-Gm-Gg: AZFdTZdqL3WbytT9V0cLm8gY3LUr45g+vdeaOdbskdyboCmIikRQHK3LjRWrnQUPbFD
	rLZbmaSK4GlfLtJoL8qUMHEUIKgY2hs5dKBY+5wx7U7D/zLD044kbPVOJSQemSr8GSFAD2ozCZp
	sDDQ+2ViAvry66RHb9KGiB9PchPmZ3/kfeDwJSzG99BHg+R0JMxj4/x2JmCkEG6bw/1aPV00SZB
	Ef7muf+BB8Hg4Qh+19Ye13XuwImcUI/Rt7p7CEpU/Fk3uSPDF8x1g5rmdhaNJ29WdKnWp7YzwB9
	eigPWklwep4gDKkKEp4FZ3HuitK9HG0ScUOnM5CGafll2V8krrzsaXWFKqxjJ9fq9hi2F86wv+X
	dCqRvV0M9tSYmMLgPutYrW8Cccj2x5twjDIQ+QDUAG5k0s5UMprVk0w2a
X-Received: by 2002:a05:6820:341c:20b0:717:da:ba2f with SMTP id
 006d021491bc7-73ac62a34abmr3321929eaf.49.1798031564482; Wed, 23 Dec 2026
 05:12:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 05:12:44 -0800
In-Reply-To: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com> <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Wed, 23 Dec 2026 05:12:44 -0800
X-Gm-Features: Aa3M54qQmCWQkQ1wxMvOFkOQiGb6Ckl4vwVd20NrOVN49HubTZcekJv9-ImBV5s
Message-ID: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

On Tue, 2026-12-22 at 17:12 +0000, Andr=C3=A9 Draszik wrote:
> I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
> the other Samsung PMICs rather than special-casing it together with
> S2DOS05 (which has no interrupt support at all).
>
> Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
> PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
> without an active consumer. That way:
>
> - With 'interrupts' in DT: regmap_add_irq_chip() masks the
>   interrupts in INT1M at probe and avoids potential spurious
>   interrupts.
>   For the remaining undocumented bits in INT1/INT1M, you can add an
>   _UNUSED entry covering the rest of the register (similar to
>   S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
>   bits get masked.
> - Without 'interrupts' in DT: sec_irq_init() already returns NULL
>   without requesting an IRQ (and with your patch 1, suspend/resume
>   won't touch it).
> - Future child drivers (like the flash LED) get the IRQ domain
>   without needing another MFD change.
>
> Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
> as non-volatile if cached) does make sense.

That makes sense, and I have updated my local v5 draft accordingly:
adding s2mpb02_irq_chip in sec-irq.c with S2MPB02_IRQ_IRLED_END
(BIT(5)) and S2MPB02_IRQ_UNUSED (GENMASK(7, 6) | GENMASK(4, 0)),
marking INT1 (0x01) precious, and keeping INT1M (0x02) non-volatile
under REGCACHE_FLAT_S.

I also checked INT1M on an SM-G9209 (Exynos7420) board: its boot
value is 0xdf (bit 5 unmasked, matching the remaining 7 bits), and
masking it to 0xff works cleanly without affecting the regulator rails.

One small detail: since INT1 is clear-on-read in Samsung's vendor
driver (so ack_base is omitted), would you prefer setting
.init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
performs one initial read of INT1 to clear any bootloader-latched
status, or keeping it omitted to match s2mpg10/s2mpg11?

I'll hold v5 until the rest of the review comments settle so we don't
reroll too quickly.

Best regards,
Jiang Tianyou
