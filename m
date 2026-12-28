Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457322;
	b=PtoaruY4NJoETbv8OwAfJ0ZMhBqBpXkjyDNMrr7Cp7CwsjuPGco9H1fb0PndyHTBezGO
	 hGyKg64Se5oIGkO/Hvr8/5E8P72Di0nnOROJJY3HcsgoGqMaVKIzM2Z2XT5v3xYCGMX27
	 8fvFUFV1E1T6L/oA5eY/oQoRh4wzdo/UYnC1pMgJtBTZK4RP+Py0VJtzgHaY5vqmFCoNj
	 d9xEZ/kRx6Gxc5IEedNe+anVkUWI75pltnx4SxxdonbD4gJoK7x9XMQJNgwci9gbAViWk
	 0u2JvfVzCFBxtFtZSY23yvuMBo0yzo7/M8xAgTunFEcY14t7bOBmttQhUV7xpNt/xyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
	b=F5BSCl23T61jf1tf+tVb/083LEmj94GfvznOrYxh+u0J55LMLFOTvA3W8IBj3457XY3q
	 RXzHVrPejwQPJE0RDzrsWoGSnwKyd4RiTes+9Ntf0Woq2nQJb0Ex1Vjk0jIhuNzPhWd3f
	 ZGtqSTeKxny8+IZkA2edQgbXywgNMBuDkVFBUcubAVedEd88rlIR+Y3Fua3AT5dfzsllV
	 UWlR4ZZVnYs4bV2t+/UfEiRyceQdrEH2hu2SkyJxG9wmdhl2+wltObe/bpC4NkAB3LBfx
	 wtkLbD0d6DPDGfKxAtwic3s0pmlhPHbexqgxzD+yowTWuni2i3s2zOiTwb1axGDRn5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ZXXFfX;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E45E606A685
	for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 11:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E45E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ZXXFfX
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so522335f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 03:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457319; x=1799062119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
        b=l5ZXXFfX2eBnhTgOS5jEa9U1LJ9iOGC+7kDDQ6xvUIxkhM4+uB5x4oqD5pMtyFmO4J
         pL/HXPm/JTR0FK9EltnRJN4sSDIxj2Al37kPXtDuNHJRhpNw0IgrUiLk2nDJSscHuXZ1
         +s6ZNdX5JKH53Y4dd2SUdr5pTIdCDfpbZVTQdXzLNB/wCec5qYRoUd3STZWS7xTMKQyk
         Pr8kA+R7eMJ46l8mc8USNhcqtnQGMjAA/bJT4IpYALSs4d8lvIZdkQ7i7DRD6u1l3Mk/
         O5imfd6xhKrvLBPgi9T8xiLz6eBAvAP0B8v3R2M1bO/kYpS+XwQJW9YzVCJTKyK+BI2C
         Tikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457319; x=1799062119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
        b=dRJUc4sP3goyWU01aQKqViqw9Jg3l/qZKjffYLC+DrKpGay3kRv2xM4hD6PwAUiyxu
         jjvzVXrpgPh1HlAZcBazAsuNhet9DOWnJvKvFpc/Lixvwi8R8SxfQiOeF//A091XF1Zi
         H6FAflc9zbbPIh9qDjCgLQWwAC4qhNjoDmqXej08B8jIVYGOUZC9CBgEHy6XbEYkN2xn
         j6edrbxv5V6VXDP67kjYQSBGTA+kEJ9ok2XOlbbr6dcO3kUV8wXE4tmUANxgPwpPJ9O6
         2wIMJ26Uf1gJcAwFFzkQrPr3F+2AikxSbFGZY3L9vvYpDFxc6Dgev1ky48dOqRtIarR2
         5LIw==
X-Forwarded-Encrypted: i=1; AL+hErGUjXGWArFTgFAIUh1YxzmXkruHKHD2KMabag9/jPRy7x9K58dp6VWa4k2NtRGmgWT0Ug3nI5dXj4In+oUmUVGwCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQo+CHd+m0x4E7xI9yW0NsXk45DZ7uC9lqC802PVL+GITogc9q
	q0XsuFdSf2PyXgW6oDGa24etfMsUGnwAuLckA7g61QJD9VRs9VXHb1Oe
X-Gm-Gg: AZFdTZcDD4Q0+4ARn3A3z1SIwM+ETLGUf+Ry9EejiP2HvSZd/BsDP+i6m4bq0Bq09Ud
	Mdgx3q156FUhEGMxPvQznAx7SpAsdsIm6NV4LjSxTR5Oe0YB0Qhp9Jy0XsiBKFkEODngi7SUii9
	ZabOZRVU22vOL40UkCocjwwMXd0Xth/4h8p9QqOyU6lW8k3i+z/VLXPCC7H8XW2yQVJlKem5zlI
	ga3QUl06TtUyyNy7NCETWD6hr5EVjVKyQVY0U5HGUg/tLHWv2L1jO/Es/Equ4p24vvhAiqxm5sd
	YL7cEwApnnKoncXaLR0VZw7apGqDf6+tTa1FrABQCe8PrkjJXeC89MF+lsBw3oTflxvoOtjv1CN
	/3tXObTUiZv8fvAWH0gfyOARk2IrdOTrwj95pEuwxS57Jax6/UV7MCXqsd4FJkRHkP5HqU6EZpQ
	0KQ4zNnONHW4oOI5eMWEe00b94M+nDW0GV/EQ1FF3UB9faxztj3+TTdQLUCjNGO42R5bm59AC8K
	3wvIjtpf5r7MKcNpdEv+Pf2JoOm6IzPG4iCLcZagOAdbbG5gbKzhBP5IdnG9cpaGBEkgReBVEoz
	/+Penn9TksaKt89CXR24O5+5S+Puc3ZJsyV08RzD9VAppST0ybpLcy7+8fOmeqxjy9nN9Uxe4zj
	unRpJUQdGdgHa+m3zVeqv+6qOcWGjnkffeieQkFQkeSzCz7lHer/9aIp6TzwGK/1wEKw7rz+9oe
	w=
X-Received: by 2002:a05:6000:41de:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4effbcc015cmr34157002f8f.15.1798457319364;
        Mon, 28 Dec 2026 03:28:39 -0800 (PST)
Received: from DESKTOP-C7CH80I.localdomain ([154.121.26.239])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm37685333f8f.32.2026.12.28.03.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:28:39 -0800 (PST)
From: Mohammed Benachir <hacenbm144@gmail.com>
To: youngmin.nam@samsung.com,
	krzk@kernel.org,
	s.nawrocki@samsung.com,
	alim.akhtar@samsung.com,
	linus.walleij@linaro.org,
	peter.griffin@linaro.org,
	semen.protsenko@linaro.org,
	ivo.ivanov.ivanov1@gmail.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] pinctrl: samsung: fix incorrect pin-bank entries on Exynos2200/7885/8890/8895
Date: Mon, 28 Dec 2026 11:24:58 +0000
Message-ID: <20261228112458.589-1-hacenbm144@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20251202093613.852109-3-youngmin.nam@samsung.com>
References: <20251202093613.852109-3-youngmin.nam@samsung.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Youngmin,

On Tue, 2 Dec 2025 at 18:36, Youngmin Nam wrote:
> Exynos2200
> - gpq0/1/2 were using EXYNOS_PIN_BANK_EINTN(), which implies a
>   'bank_type_off' layout (.fld_width = {4,1,2,2,2,2}).
> - Per the SoC TRM these banks must use the 'alive' layout
>   (.fld_width = {4,1,4,4}).

I tested the Exynos2200 part of this patch on a Galaxy S22 Ultra
(SM-S908B, b0s): patches 1/5 and 2/5 on a 6.17 kernel with my
own drivers and two SELinux fixes. The Exynos8890 hunks do not apply there
because 6.17 does not have that SoC, I left them out.

The patch is right, gpq0/1/2 have 4-bit pull and drive fields. Registers
of the alive controller (0x15850000):

         PUD      DRV
  gpq0   0x3330   0x00
  gpq1   0x0011   0x44
  gpq2   0x0011   0x00

gpq0 was set by my Bluetooth driver (pull-up on pins 1 to 3). gpq1 and
gpq2 have two pins each and I know of nothing in my kernel that sets them,
so these should be the values left by the bootloader.

"pins" in debugfs, the lines that differ:

            before            after
  gpq0-1    PUD 0  DRV 0      PUD 3  DRV 0
  gpq0-3    PUD 0  DRV 0      PUD 3  DRV 0
  gpq1-0    PUD 1  DRV 0      PUD 1  DRV 4
  gpq1-1    PUD 0  DRV 1      PUD 1  DRV 4
  gpq2-1    PUD 0  DRV 0      PUD 1  DRV 0

With the patch I also let the driver write the same pull values again
through pin_config_set() for all 8 pins, and the registers did not change.
gpq0 is the UART of the Bluetooth chip (uart1_bus in
exynos2200-pinctrl.dtsi, all four pins with pull-up). From the code, the
old table would write 0xff there instead of 0x3333.

The phone boots Android with this kernel. Music and a phone call over
Bluetooth work. They also worked before, because my Bluetooth driver sets
these pins itself.

Not tested: patch 3/5 (FLTCON) and system suspend.

Tested-by: Mohammed Benachir <hacenbm144@gmail.com> # Exynos2200

I used an AI assistant (Claude) for the test modules and this mail.

Regards,
Mohammed
