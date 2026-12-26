Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304341;
	b=2LtLUVN5Oq6MojY26bgXcZ6o1F7UokSw9c1cQ6TCxTktzVWkVpCw1G1EZb4bNNwY7SlI
	 p+wkQ3rDpKAX/I9ylenpuo93x90LAaHgDFVYixs7C5OLmuJnSuQy7bDs3XU0rH0YetBp6
	 2I4vDxiXcIx1o6QIbqaW3QUnfVP9msLdoZwnx879wjTuZuW/ZPl295yY+FDCFx1WEUcX4
	 rAMMVi63ssl4lGDwo37Qc5HXYP56dXFWXab8PUNPPZR24qQZuQUkv2fOwp5zFsd2TUSrr
	 jlAh/0SdSkajOvGzw0nhspBBCVq37iMmAHA4cx7gsZIeZ007a5zxTVs8hzIaYk2Gm9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O55yg5PR4ODqost0dFymoxhhOCYO2zohQwUTDrWLa8Y=;
	b=GAV865WnUAavyAX6uTJMXoFyoaWoSxoYwvxbycxsdMqVbp70qDNyS0j/UuJd5nEaw9Wz
	 pLA8tqs8NbaVX7K7fQYLXsP88UYRvv17yCFS7gLd+0cfIvmsFm6QAwrIXn/YnAUhiZfTg
	 6w3aKKXY9IhqkIsAaVDtHzcKjkN+YdQXeRPn9VSBrfdn1shBHd5bjJ//tsPFsDYqTSHkW
	 4BsEKSt1LDULtozqhiUpqG9I9KoWFv4OZvRglFx0b2pjjtvtvgAM6NWGdXSmwHPzJpequ
	 V6fIqkvexHsMqqM0HceQrc9kTkRQVM4Vbq5dqs3JFXvCPYI42pSLZ7gzXV1C1PVjGTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaiPbdMa;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CE8606A68C
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 16:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CE8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaiPbdMa
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9264e17585dso35051706d6.2
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304339; x=1798909139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O55yg5PR4ODqost0dFymoxhhOCYO2zohQwUTDrWLa8Y=;
        b=KaiPbdMa9B4l/LGf99ICPHPNRjA4o8D4ikRXuPrIwViejbpHFmk34DZUlfIYnVTPxv
         CCDBt37Dd568Bbmm0Kd1nkYB430cStCfwaGES7UO0l++cDTv11MuC1QGmPyL4Yn0hacx
         K5AAxWLo8dojoun7FuScDG/Xv4p1/kHiw69kgoSKYbFAT5AG3TdWc5CsClCjFzQ5YqUS
         ZDTMFyLBAmVvZ/a2lDg/kxNMkwejgIa7vMRJygbg7B0GvxiaEU7hS0gbTC9g+6WBqQ2O
         PWhRVVHLZAbMatWPLC8SC0b3SKkpPXkVPIcxU+ilP6xAUi1SRF6afl7jkwQtAXfPMAQB
         VvGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304339; x=1798909139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O55yg5PR4ODqost0dFymoxhhOCYO2zohQwUTDrWLa8Y=;
        b=bXDZ2/+7ar0D5PiTT2Yb50ubo2YFNd6WCmlzMzUkJigfrt6lxFcfyWKkDkjiDV40Xm
         3zY+wqO5j1Hh5IvJo9Eww/dbRmW+rNU9OTfYTY0JhYBU7IwuS6PZvKK4LodjLbK7DHpR
         UhQUXO8uIuYGNj1CdYPzPbAnfpIKTFQFsIqB6TJ7aaKGqJhTgXtpvapRpI0UB2PRT3dI
         qDzRHZldeKGcB8m1z+RtDN/a2ZCLDZhi1I8l0p7OXElYUOB2C1qdzFTsxQCn5c1kVvW2
         TbTr22R/qa3dhZZQPB2Ua0Jv5QQrB4+meogCGewnqk9UPhYE15ZNUTq0C88KuOnLL8ZW
         Ey5A==
X-Forwarded-Encrypted: i=1; AL+hErGrI99labz1dfzrM2u+SPoWOGt2Ka7FlhW0hgzpf9haIEDpVkcHU5aethWP5QCeFKlvfZqithSvhIMQHHVT/s3mhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGe8tx2bW3qGGctFk5RiMOx3UPAXbdsz6srd9kqHxAC9luZ6mUV
	wJLWidUGhGgbjvhsLY0p6/QFuV3Muatry1rRCwiVfLSBqIyA0NPUaaCh
X-Gm-Gg: AZFdTZejt2RTnnA412XZn+99NBp3N00Z6t7HDDytDUiOwG+pTOYLRaQgkJChKlktB7e
	sjw5NKKSmYPie2y9Eo5u7JQy6kBHwx2cYoDWdyRICVUK2eqhDQSV+2DB+gJqAn1w2zkmJPI1xck
	Ff/ddr4nya6g/JiCtkuUhth/cTbxR9AvSN/baeui7973v7p1Yb6NfwT4jbXmbSHZCOM4a/1MTJb
	+dQLTXjb74anFRgJ4++jUAdFRei94XzYoJBuPRkDdRV3Bv9ICCvbnOCq0+/XDHD9hOyw8edU6yT
	gCIkK8kW5oCNjzZ01Mp/YHyQK+zwXczX6DcqPXD+DLRsXg/pZTyiE4jswabq/QAFcaFPwlaj/Be
	0x8VVLpgZ66ZbrMlV17J51m0g0zmSYcLJSBw2vEe5ab/WAqkXLkVfa45xhUc9LQaNKy5nTRc+JR
	cnF0wlFcb7j7MbJVDYuKQNwRsO2JHm0Xq+CX8NsW2+ne+xm7Vi3O9QYcq39YrzrCDyIf3K/js0k
	ejupOwEpNSsdPc7wYtuXGb7TVPHUtvw3AP3TXrTBEH1dmMXLd++VePFGf6VkCAdTXnw0766C9zv
	fPvw7daH+NBRGe+qUVFAjg1JzQa/JFb/517KIcGpNR4HZVggE5CdB1Evn9YQ9CFJ/19OFZpIxlJ
	va+PPOq4w83jpsmUW5mouuw5Jnng9DA1LUV4P8vL2u2j3ISnxkYebWeAvh6dj7OHN6qUoeMa7Qr
	/wtcLECVokvj/aBlOTSZfZ+YeiTsYDMBDZfld5EYbdbqE7pr3s9ilGQg==
X-Received: by 2002:a05:6214:5284:b0:924:91d8:be61 with SMTP id 6a1803df08f44-9249fc380fdmr279285076d6.6.1798304339501;
        Sat, 26 Dec 2026 08:58:59 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:59 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 5/5] pinctrl: samsung: Add zumapro SoC pinctrl configuration
Date: Sat, 26 Dec 2026 11:58:41 -0500
Message-ID: <20261226165841.95848-6-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

Add support for the pin-controller found on the zumapro SoC (Google Tensor
G4) used in Pixel 9 phones. The banks have the same register layout as the
ones of gs101.

The wakeup interrupts also work like on gs101, with two differences: their
numbers are fixed for each bank, and the firmware does not allow writes to
the third wakeup mask register, so use only two.

The firmware resets the banks in system sleep. Save and restore them in the
system core callbacks, because the consumers use their pins in the noirq
phase. The wakeup mask is then also written after the dedicated wakeup
interrupts are armed.

The banks are the same as on zuma (Google Tensor G3). Name the ones that
were tested on a Pixel 8 after zuma.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 197 ++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  23 ++
 drivers/pinctrl/samsung/pinctrl-exynos.h      |  12 ++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  42 ++++
 drivers/pinctrl/samsung/pinctrl-samsung.h     |   9 +
 5 files changed, 283 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
index 3983979631c9..600252de8d2b 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
@@ -2351,6 +2351,203 @@ const struct samsung_pinctrl_of_match_data gs101_of_data __initconst = {
 	.num_ctrl	= ARRAY_SIZE(gs101_pin_ctrl),
 };
 
+/* pin banks of zuma pin-controller (ALIVE) */
+static const struct samsung_pin_bank_data zuma_pin_alive[] = {
+	ZUMAPRO_PIN_BANK_EINTW(4, 0x0, "gpa0", 0x00, 0x00, 0),
+	ZUMAPRO_PIN_BANK_EINTW(6, 0x20, "gpa1", 0x04, 0x04, 4),
+	ZUMAPRO_PIN_BANK_EINTW(4, 0x40, "gpa2", 0x08, 0x0c, 10),
+	ZUMAPRO_PIN_BANK_EINTW(4, 0x60, "gpa3", 0x0c, 0x10, 14),
+	ZUMAPRO_PIN_BANK_EINTW(2, 0x80, "gpa4", 0x10, 0x14, 18),
+	ZUMAPRO_PIN_BANK_EINTW(6, 0xa0, "gpa6", 0x14, 0x18, 20),
+	ZUMAPRO_PIN_BANK_EINTW(8, 0xc0, "gpa7", 0x18, 0x20, 26),
+	ZUMAPRO_PIN_BANK_EINTW(4, 0xe0, "gpa8", 0x1c, 0x28, 34),
+	ZUMAPRO_PIN_BANK_EINTW(7, 0x100, "gpa9", 0x20, 0x2c, 38),
+	ZUMAPRO_PIN_BANK_EINTW(5, 0x120, "gpa10", 0x24, 0x34, 45),
+};
+
+/* pin banks of zuma pin-controller (CUSTOM_ALIVE) */
+static const struct samsung_pin_bank_data zuma_pin_custom_alive[] = {
+	ZUMAPRO_PIN_BANK_EINTW(1, 0x0, "gpn0", 0x00, 0x00, 192),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0x20, "gpn1", 0x04, 0x04, 193),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0x40, "gpn2", 0x08, 0x08, 194),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0x60, "gpn3", 0x0c, 0x0c, 195),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0x80, "gpn4", 0x10, 0x10, 196),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0xa0, "gpn5", 0x14, 0x14, 197),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0xc0, "gpn6", 0x18, 0x18, 198),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0xe0, "gpn7", 0x1c, 0x1c, 199),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0x100, "gpn8", 0x20, 0x20, 200),
+	ZUMAPRO_PIN_BANK_EINTW(1, 0x120, "gpn9", 0x24, 0x24, 201),
+};
+
+/* pin banks of zuma pin-controller (FAR_ALIVE) */
+static const struct samsung_pin_bank_data zuma_pin_far_alive[] = {
+	ZUMAPRO_PIN_BANK_EINTW(8, 0x0, "gpa5", 0x00, 0x00, 50),
+};
+
+/* pin banks of zumapro pin-controller (GSACORE0) */
+static const struct samsung_pin_bank_data zumapro_pin_gsacore0[] = {
+	GS101_PIN_BANK_EINTG(2, 0x0, "gps0", 0x00, 0x00),
+};
+
+/* pin banks of zumapro pin-controller (GSACORE1) */
+static const struct samsung_pin_bank_data zumapro_pin_gsacore1[] = {
+	GS101_PIN_BANK_EINTG(4, 0x0, "gps1", 0x00, 0x00),
+};
+
+/* pin banks of zumapro pin-controller (GSACORE2) */
+static const struct samsung_pin_bank_data zumapro_pin_gsacore2[] = {
+	GS101_PIN_BANK_EINTG(4, 0x0, "gps2", 0x00, 0x00),
+};
+
+/* pin banks of zumapro pin-controller (GSACORE3) */
+static const struct samsung_pin_bank_data zumapro_pin_gsacore3[] = {
+	GS101_PIN_BANK_EINTG(3, 0x0, "gps3", 0x00, 0x00),
+};
+
+/* pin banks of zumapro pin-controller (GSACTRL) */
+static const struct samsung_pin_bank_data zumapro_pin_gsactrl[] = {
+	GS101_PIN_BANK_EINTW(4, 0x0, "gps4", 0x00, 0x00),
+};
+
+/* pin banks of zuma pin-controller (PERIC0) */
+static const struct samsung_pin_bank_data zuma_pin_peric0[] = {
+	GS101_PIN_BANK_EINTG(5, 0x0, "gpp0", 0x00, 0x00),
+	GS101_PIN_BANK_EINTG(4, 0x20, "gpp1", 0x04, 0x08),
+	GS101_PIN_BANK_EINTG(4, 0x40, "gpp2", 0x08, 0x0c),
+	GS101_PIN_BANK_EINTG(2, 0x60, "gpp3", 0x0c, 0x10),
+	GS101_PIN_BANK_EINTG(4, 0x80, "gpp4", 0x10, 0x14),
+	GS101_PIN_BANK_EINTG(2, 0xa0, "gpp5", 0x14, 0x18),
+	GS101_PIN_BANK_EINTG(4, 0xc0, "gpp6", 0x18, 0x1c),
+	GS101_PIN_BANK_EINTG(2, 0xe0, "gpp7", 0x1c, 0x20),
+	GS101_PIN_BANK_EINTG(4, 0x100, "gpp8", 0x20, 0x24),
+	GS101_PIN_BANK_EINTG(2, 0x120, "gpp9", 0x24, 0x28),
+	GS101_PIN_BANK_EINTG(4, 0x140, "gpp10", 0x28, 0x2c),
+	GS101_PIN_BANK_EINTG(2, 0x160, "gpp11", 0x2c, 0x30),
+	GS101_PIN_BANK_EINTG(4, 0x180, "gpp12", 0x30, 0x34),
+	GS101_PIN_BANK_EINTG(2, 0x1a0, "gpp13", 0x34, 0x38),
+	GS101_PIN_BANK_EINTG(2, 0x1c0, "gpp14", 0x38, 0x3c),
+	GS101_PIN_BANK_EINTG(2, 0x1e0, "gpp15", 0x3c, 0x40),
+	GS101_PIN_BANK_EINTG(2, 0x200, "gpp17", 0x40, 0x44),
+	GS101_PIN_BANK_EINTG(4, 0x220, "gpp16", 0x44, 0x48),
+};
+
+/* pin banks of zuma pin-controller (PERIC1) */
+static const struct samsung_pin_bank_data zuma_pin_peric1[] = {
+	GS101_PIN_BANK_EINTG(8, 0x0, "gpp19", 0x00, 0x00),
+	GS101_PIN_BANK_EINTG(4, 0x20, "gpp20", 0x04, 0x08),
+	GS101_PIN_BANK_EINTG(8, 0x40, "gpp21", 0x08, 0x0c),
+	GS101_PIN_BANK_EINTG(4, 0x60, "gpp24", 0x0c, 0x14),
+	GS101_PIN_BANK_EINTG(4, 0x80, "gpp22", 0x10, 0x18),
+	GS101_PIN_BANK_EINTG(4, 0xa0, "gpp23", 0x14, 0x1c),
+};
+
+/* pin banks of zumapro pin-controller (HSI1) */
+static const struct samsung_pin_bank_data zumapro_pin_hsi1[] = {
+	GS101_PIN_BANK_EINTG(4, 0x0, "gph0", 0x00, 0x00),
+	GS101_PIN_BANK_EINTG(8, 0x20, "gph1", 0x04, 0x04),
+	GS101_PIN_BANK_EINTG(4, 0x40, "gph2", 0x08, 0x0c),
+};
+
+/* pin banks of zuma pin-controller (HSI2) */
+static const struct samsung_pin_bank_data zuma_pin_hsi2[] = {
+	GS101_PIN_BANK_EINTG(6, 0x0, "gph3", 0x00, 0x00),
+	GS101_PIN_BANK_EINTG(7, 0x20, "gph4", 0x04, 0x08),
+};
+
+/* pin banks of zuma pin-controller (HSI2UFS) */
+static const struct samsung_pin_bank_data zuma_pin_hsi2ufs[] = {
+	GS101_PIN_BANK_EINTG(2, 0x0, "gph5", 0x00, 0x00),
+};
+
+static const struct samsung_pin_ctrl zumapro_pin_ctrl[] __initconst = {
+	{
+		/* pin banks of zumapro pin-controller (ALIVE) */
+		.pin_banks	= zuma_pin_alive,
+		.nr_banks	= ARRAY_SIZE(zuma_pin_alive),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+		.retention_data = &no_retention_data,
+	}, {
+		/* pin banks of zumapro pin-controller (CUSTOM_ALIVE) */
+		.pin_banks	= zuma_pin_custom_alive,
+		.nr_banks	= ARRAY_SIZE(zuma_pin_custom_alive),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+		.retention_data = &no_retention_data,
+	}, {
+		/* pin banks of zumapro pin-controller (FAR_ALIVE) */
+		.pin_banks	= zuma_pin_far_alive,
+		.nr_banks	= ARRAY_SIZE(zuma_pin_far_alive),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+		.retention_data = &no_retention_data,
+	}, {
+		/* pin banks of zumapro pin-controller (GSACORE0) */
+		.pin_banks	= zumapro_pin_gsacore0,
+		.nr_banks	= ARRAY_SIZE(zumapro_pin_gsacore0),
+	}, {
+		/* pin banks of zumapro pin-controller (GSACORE1) */
+		.pin_banks	= zumapro_pin_gsacore1,
+		.nr_banks	= ARRAY_SIZE(zumapro_pin_gsacore1),
+	}, {
+		/* pin banks of zumapro pin-controller (GSACORE2) */
+		.pin_banks	= zumapro_pin_gsacore2,
+		.nr_banks	= ARRAY_SIZE(zumapro_pin_gsacore2),
+	}, {
+		/* pin banks of zumapro pin-controller (GSACORE3) */
+		.pin_banks	= zumapro_pin_gsacore3,
+		.nr_banks	= ARRAY_SIZE(zumapro_pin_gsacore3),
+	}, {
+		/* pin banks of zumapro pin-controller (GSACTRL) */
+		.pin_banks	= zumapro_pin_gsactrl,
+		.nr_banks	= ARRAY_SIZE(zumapro_pin_gsactrl),
+	}, {
+		/* pin banks of zumapro pin-controller (PERIC0) */
+		.pin_banks	= zuma_pin_peric0,
+		.nr_banks	= ARRAY_SIZE(zuma_pin_peric0),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	}, {
+		/* pin banks of zumapro pin-controller (PERIC1) */
+		.pin_banks	= zuma_pin_peric1,
+		.nr_banks	= ARRAY_SIZE(zuma_pin_peric1),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	}, {
+		/* pin banks of zumapro pin-controller (HSI1) */
+		.pin_banks	= zumapro_pin_hsi1,
+		.nr_banks	= ARRAY_SIZE(zumapro_pin_hsi1),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	}, {
+		/* pin banks of zumapro pin-controller (HSI2) */
+		.pin_banks	= zuma_pin_hsi2,
+		.nr_banks	= ARRAY_SIZE(zuma_pin_hsi2),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	}, {
+		/* pin banks of zumapro pin-controller (HSI2UFS) */
+		.pin_banks	= zuma_pin_hsi2ufs,
+		.nr_banks	= ARRAY_SIZE(zuma_pin_hsi2ufs),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	},
+};
+
+const struct samsung_pinctrl_of_match_data zumapro_of_data __initconst = {
+	.ctrl		= zumapro_pin_ctrl,
+	.num_ctrl	= ARRAY_SIZE(zumapro_pin_ctrl),
+	.syscore_pm	= true,
+};
+
 /* pin banks of artpec8 pin-controller (FSYS0) */
 static const struct samsung_pin_bank_data artpec8_pin_banks0[] __initconst = {
 	ARTPEC_PIN_BANK_EINTG(5, 0x000, "gpf0", 0x00),
diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index b403b5b598a3..d1f465faca36 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -620,10 +620,33 @@ static const struct exynos_irq_chip gs101_wkup_irq_chip __initconst = {
 	.set_eint_wakeup_mask = gs101_pinctrl_set_eint_wakeup_mask,
 };
 
+/* The firmware refuses writes to the third mask register, which has no pins */
+static const struct exynos_irq_chip zumapro_wkup_irq_chip __initconst = {
+	.chip = {
+		.name = "zumapro_wkup_irq_chip",
+		.irq_unmask = exynos_irq_unmask,
+		.irq_mask = exynos_irq_mask,
+		.irq_ack = exynos_irq_ack,
+		.irq_set_type = exynos_irq_set_type,
+		.irq_set_wake = gs101_wkup_irq_set_wake,
+		.irq_request_resources = exynos_irq_request_resources,
+		.irq_release_resources = exynos_irq_release_resources,
+	},
+	.eint_con = EXYNOS7_WKUP_ECON_OFFSET,
+	.eint_mask = EXYNOS7_WKUP_EMASK_OFFSET,
+	.eint_pend = EXYNOS7_WKUP_EPEND_OFFSET,
+	.eint_num_wakeup_reg = 2,
+	.eint_wake_mask_reg = GS101_EINT_WAKEUP_MASK,
+	.eint_fixed_num = true,
+	.set_eint_wakeup_mask = gs101_pinctrl_set_eint_wakeup_mask,
+};
+
 /* list of external wakeup controllers supported */
 static const struct of_device_id exynos_wkup_irq_ids[] = {
 	{ .compatible = "google,gs101-wakeup-eint",
 			.data = &gs101_wkup_irq_chip },
+	{ .compatible = "google,zumapro-wakeup-eint",
+			.data = &zumapro_wkup_irq_chip },
 	{ .compatible = "samsung,s5pv210-wakeup-eint",
 			.data = &s5pv210_wkup_irq_chip },
 	{ .compatible = "samsung,exynos4210-wakeup-eint",
diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.h b/drivers/pinctrl/samsung/pinctrl-exynos.h
index 92bf8f0f1eb0..2cfab5e3b0db 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.h
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.h
@@ -256,6 +256,18 @@
 		.name			= id				\
 	}
 
+#define ZUMAPRO_PIN_BANK_EINTW(pins, reg, id, offs, fltcon_offs, num)	\
+	{								\
+		.type			= &exynos850_bank_type_alive,	\
+		.pctl_offset		= reg,				\
+		.nr_pins		= pins,				\
+		.eint_type		= EINT_TYPE_WKUP,		\
+		.eint_offset		= offs,				\
+		.eint_num		= num,				\
+		.eint_fltcon_offset	= fltcon_offs,			\
+		.name			= id				\
+	}
+
 #define ARTPEC_PIN_BANK_EINTG(pins, reg, id, offs)			\
 	{								\
 		.type			= &artpec_bank_type_off,	\
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 05d7abd75af2..6124fa184530 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -27,6 +27,7 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/syscore_ops.h>
 
 #include "../core.h"
 #include "pinctrl-samsung.h"
@@ -1192,8 +1193,11 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 	return ctrl;
 }
 
+static const struct syscore_ops samsung_pinctrl_syscore_ops;
+
 static int samsung_pinctrl_probe(struct platform_device *pdev)
 {
+	const struct samsung_pinctrl_of_match_data *of_data;
 	struct samsung_pinctrl_drv_data *drvdata;
 	const struct samsung_pin_ctrl *ctrl;
 	struct device *dev = &pdev->dev;
@@ -1210,6 +1214,7 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 		return PTR_ERR(ctrl);
 	}
 	drvdata->dev = dev;
+	of_data = of_device_get_match_data(dev);
 
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret < 0 && ret != -ENXIO)
@@ -1256,6 +1261,12 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, drvdata);
 
+	if (of_data->syscore_pm) {
+		drvdata->syscore.ops = &samsung_pinctrl_syscore_ops;
+		drvdata->syscore.data = drvdata;
+		register_syscore(&drvdata->syscore);
+	}
+
 	return 0;
 
 err_unregister:
@@ -1276,6 +1287,8 @@ static int __maybe_unused samsung_pinctrl_suspend(struct device *dev)
 	struct samsung_pin_bank *bank;
 	int i;
 
+	drvdata->syscore_resumed = false;
+
 	for (i = 0; i < drvdata->nr_banks; i++) {
 		bank = &drvdata->pin_banks[i];
 		const void __iomem *reg = bank->pctl_base + bank->pctl_offset;
@@ -1331,6 +1344,9 @@ static int __maybe_unused samsung_pinctrl_resume(struct device *dev)
 	struct samsung_pin_bank *bank;
 	int i;
 
+	if (drvdata->syscore_resumed)
+		return 0;
+
 	for (i = 0; i < drvdata->nr_banks; i++) {
 		bank = &drvdata->pin_banks[i];
 		if (drvdata->resume)
@@ -1374,6 +1390,30 @@ static int __maybe_unused samsung_pinctrl_resume(struct device *dev)
 	return 0;
 }
 
+/*
+ * For firmware that resets the banks in system sleep. This runs after the noirq
+ * callbacks of the consumers in suspend, and before them in resume.
+ */
+static int samsung_pinctrl_syscore_suspend(void *data)
+{
+	struct samsung_pinctrl_drv_data *drvdata = data;
+
+	return samsung_pinctrl_suspend(drvdata->dev);
+}
+
+static void samsung_pinctrl_syscore_resume(void *data)
+{
+	struct samsung_pinctrl_drv_data *drvdata = data;
+
+	samsung_pinctrl_resume(drvdata->dev);
+	drvdata->syscore_resumed = true;
+}
+
+static const struct syscore_ops samsung_pinctrl_syscore_ops = {
+	.suspend = samsung_pinctrl_syscore_suspend,
+	.resume = samsung_pinctrl_syscore_resume,
+};
+
 static const struct of_device_id samsung_pinctrl_dt_match[] = {
 #ifdef CONFIG_PINCTRL_EXYNOS_ARM
 	{ .compatible = "samsung,exynos3250-pinctrl",
@@ -1400,6 +1440,8 @@ static const struct of_device_id samsung_pinctrl_dt_match[] = {
 		.data = &artpec9_of_data },
 	{ .compatible = "google,gs101-pinctrl",
 		.data = &gs101_of_data },
+	{ .compatible = "google,zumapro-pinctrl",
+		.data = &zumapro_of_data },
 	{ .compatible = "samsung,exynos2200-pinctrl",
 		.data = &exynos2200_of_data },
 	{ .compatible = "samsung,exynos5433-pinctrl",
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 0a8c51c3ff8f..745ddda16b0f 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -20,6 +20,7 @@
 #include <linux/pinctrl/machine.h>
 
 #include <linux/gpio/driver.h>
+#include <linux/syscore_ops.h>
 
 /**
  * enum pincfg_type - possible pin configuration types supported.
@@ -315,6 +316,8 @@ struct samsung_pin_ctrl {
  *	device suspend, see samsung_pinctrl_suspend()
  * @resume: platform specific resume callback, executed during pin controller
  *	device suspend, see samsung_pinctrl_resume()
+ * @syscore: system core callbacks, only used with syscore_pm.
+ * @syscore_resumed: the system core callback has restored the banks.
  */
 struct samsung_pinctrl_drv_data {
 	struct list_head		node;
@@ -339,16 +342,21 @@ struct samsung_pinctrl_drv_data {
 
 	void (*suspend)(struct samsung_pin_bank *bank);
 	void (*resume)(struct samsung_pin_bank *bank);
+
+	struct syscore			syscore;
+	bool				syscore_resumed;
 };
 
 /**
  * struct samsung_pinctrl_of_match_data: OF match device specific configuration data.
  * @ctrl: array of pin controller data.
  * @num_ctrl: size of array @ctrl.
+ * @syscore_pm: save and restore the banks in the system core callbacks.
  */
 struct samsung_pinctrl_of_match_data {
 	const struct samsung_pin_ctrl	*ctrl;
 	unsigned int			num_ctrl;
+	bool				syscore_pm;
 };
 
 /**
@@ -405,6 +413,7 @@ extern const struct samsung_pinctrl_of_match_data exynosautov9_of_data;
 extern const struct samsung_pinctrl_of_match_data exynosautov920_of_data;
 extern const struct samsung_pinctrl_of_match_data fsd_of_data;
 extern const struct samsung_pinctrl_of_match_data gs101_of_data;
+extern const struct samsung_pinctrl_of_match_data zumapro_of_data;
 extern const struct samsung_pinctrl_of_match_data s3c64xx_of_data;
 extern const struct samsung_pinctrl_of_match_data s5pv210_of_data;
 
-- 
2.98.0

