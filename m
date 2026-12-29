Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575997;
	b=4O8262GD/o4flPdFcz8HWwYqIcz8FZiGu3xrIBIDgFIsEI5tSglGc2J3+gySLM4gHYU3
	 J3w1ZSylKWDX6WZBvxgU9hAVvVI0wi1vPx+5OjnNyXzbgwnV/Av+uSbO2Go/3ufML8ZFZ
	 t2WejxSvd2s1lhnD1+vLnPUyVRForRel3fvq6B/YOiYu83eexVwhSaCluK8CHBqOS1JHG
	 xDlE34Hdv6TN+qDiX2GiK+h5ZvLxXb0ZUbsgkzK5QONE/R0HmgMIknhipUGSnYQL/drfu
	 pNj07RBpm6Vx6tjnjYfy1HruWZvaBBdgGYB2nFzVdjl2iKIOGE8AuAPHYifZRN0ShYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qEE8QnzGAwYeOkA1uKkTBEfXRfVsOC/MWvpf8sEhxXU=;
	b=DNrWvhac3OBTUhXlSUOYgX2N9arWoMKS2L5qFle9VQ05eLQQxdJcaR5wim1kcWkq9Nv1
	 kOjeeR8z57h+6e9yQmmPmL1slYljZaOuzWIEhRVW8kybuYMXDkxqZOsVpDx0yDc4AhSTz
	 Hse64hcswB+kPuLEnKFSQsMCNG/JNTfYCBnX92CoSdGBxkS9ty7kYeXkhGGEv+J88zoiV
	 1NYCClPGxilxqRFZKs0/hASEUSwoLhcUPPxsscv0MdFjq/niLcVXCMqaRTGmhcYRCNQVt
	 oZJeMhCdZs4Bwt18ZQc7M2dO+leGzYUdKKFSLIJVM6xx6W9Y+R+0YIdqr81okMKbs4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WybnWyUZ;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9E8606A6B7
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9E8606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WybnWyUZ
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-924840cd914so55518786d6.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575995; x=1799180795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEE8QnzGAwYeOkA1uKkTBEfXRfVsOC/MWvpf8sEhxXU=;
        b=WybnWyUZUNOhXYe+76Oo8cSHnbmYAaQu+2mayZs+nKeroMnZ0+maqjkcDPqHO8Yp5W
         ktS4ji54c3tZ8NZ7U11H0uiJCBaMG4vnTdtO9tf63sYH1P/uCdOBNsJWRyF13pjMufRp
         NgBo02qoJ/jdyBjKgpYLE8S7J+ttjmieFAMWhDcoeFyLM7qGb2HPClwePUXdrbm1uw8Y
         1VM3kDhuMDF3qNItpa3Twb0h/BmLITyQHJyW5kNfFvmY0XlDZxxnsQcnO+uUD7rgAnLt
         xa65Mr04KCRduE4DPUzUk6F49nlNItSQlMYpQkj3KmFHi71L84mFmS99p/4Y32I8eBK0
         HieA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575995; x=1799180795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qEE8QnzGAwYeOkA1uKkTBEfXRfVsOC/MWvpf8sEhxXU=;
        b=yg8v5cT/rEwW2cd3kpjl+iHJZZSjpWKyWPmqfpuP+Ty0kOXDdkNTHjXQIloB7ICTwp
         F30extMKqt2DZpVTBxuiih8a2zM5MfoGwy9tcmjuNRsmeaokBrcsbJJmoSTn83MFiOfD
         k9IYjcmZzBBcqGYiTgBl4eHKY5p4v1IQDQyuSlmJYXQgKk/++1XoeyB/SIxfej7sxAKp
         9z/OKFDSHueAgObZbrH/ge2imHvwJ/WISmTc/m3cDLskRxf3Bose6hqLC7xhBjyKoef5
         JgBz8BWHbxs76qRAPS1D4WynCBB/DUTevGu6tnpqEz5mLD5o13UMo9CxbJf1tHuX7icB
         Zf4A==
X-Forwarded-Encrypted: i=1; AL+hErGmJPUXTRufba7oTenge2BI01f4nNzlsEaeOz6vJt2f6vdnBHMHgR0kAsw/XJxyovPKndx8osbERmF2C6myDCx4uQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3DePmnHrN3jgJYeD10iMli9nQ/MAX3hMcDafhBnxeeev09jJ8
	XpKgSxH36vFZ7VokBeLUjqrzReeThMymw/sHpSILGpGjENtVnA4PferF
X-Gm-Gg: AZFdTZf5xscYF8kd3IYTsPp69/5+OEIb+IzLEVNPHWmObzRxHa6gCtZeFcFdJYsI+8r
	k8KznrvRal2Ui/x3e5ucnrVEvR4nJoaGqsBUINuDjZrCavxuPmJqxbkMPI027B88RVbnTxqOxkQ
	mOzmVJACAIKhihVe/TM4+nQj0BZJHk8BfEPSo3mGa6CRWKjMbwa1DydIQz6/eydi4rV0Mf9mR8/
	to9EwDIF8EskgyCML2RsC87S5xh6KPQFpeBW63Lvoy2a4tjewXd9wWRTCYgP6FNTbVws27PvtVF
	oJHnpCG/bLAjKgMVAnBLstxoVYhOaNFc7hBfYgGACddV/DcXbG75uf3twoH8tFTWeJi6Kbdq2ZP
	CDmmHM+qCroRuY/EyP9RGgAQWYePybr1iabbTCAbIMtw7P4XiSFERQ9NnHOpEqsBNlrKsJmo8SX
	R5epXtSzzYi3FGp2aZ0R5eVLJbZ8VFSnvFUkDqCLb6hch+4xxybb+U6ISjl6yCLa9dGF1Z6JBg7
	pt/lCx7Q4auxlTcCQ8wOZx68zZM59/V6aYp06IeT2zzNOkatKjTT/XcLs9/f+qmj7H8e36/xnqg
	rWb5EkGZybQYqCMOjnfpXm2NLYA6qwo+JCC1JKGiuS0/UmXHp/BS9sRuVi3Xl2InxLKrE03Ec4G
	yzNZjQAcJB18wZ4IJsn857EBoyEgwCQpAnZj3ygqPl91osr2le4L8m6qpTTKc
X-Received: by 2002:a05:6214:cce:b0:926:5eec:c033 with SMTP id 6a1803df08f44-9265eecc20cmr301468006d6.57.1798575995404;
        Tue, 29 Dec 2026 12:26:35 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:34 -0800 (PST)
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
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH v2 3/6] pinctrl: samsung: Store the wakeup interrupt numbers in the bank data
Date: Tue, 29 Dec 2026 15:26:24 -0500
Message-ID: <20261229202627.735341-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

The number of a wakeup interrupt selects its bit in the wakeup mask
registers of the PMU. The driver gets the numbers by counting the pins of
all banks with wakeup interrupts, in the order in which the pin controllers
probe. This is right for gs101, but on Google Tensor G3 (GS301) and Google
Tensor G4 (GS401) the numbers have gaps and do not follow the order of the
controllers. Counted numbers select the wrong mask bits there, so pins like
the wakeup request of the modem cannot wake up the system.

Only the wakeup mask of gs101 uses the numbers. Store them in the bank data
of gs101 instead of counting, as the vendor driver does. They stay the
same, but no longer depend on the probe order.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 24 +++++++++----------
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  4 ----
 drivers/pinctrl/samsung/pinctrl-exynos.h      |  6 ++++-
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  1 +
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  4 ++--
 5 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
index 3983979631c9..73d935bd900c 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
@@ -2211,22 +2211,22 @@ const struct samsung_pinctrl_of_match_data fsd_of_data __initconst = {
 
 /* pin banks of gs101 pin-controller (ALIVE) */
 static const struct samsung_pin_bank_data gs101_pin_alive[] = {
-	GS101_PIN_BANK_EINTW(8, 0x0, "gpa0", 0x00, 0x00),
-	GS101_PIN_BANK_EINTW(7, 0x20, "gpa1", 0x04, 0x08),
-	GS101_PIN_BANK_EINTW(5, 0x40, "gpa2", 0x08, 0x10),
-	GS101_PIN_BANK_EINTW(4, 0x60, "gpa3", 0x0c, 0x18),
-	GS101_PIN_BANK_EINTW(4, 0x80, "gpa4", 0x10, 0x1c),
-	GS101_PIN_BANK_EINTW(7, 0xa0, "gpa5", 0x14, 0x20),
-	GS101_PIN_BANK_EINTW(8, 0xc0, "gpa9", 0x18, 0x28),
-	GS101_PIN_BANK_EINTW(2, 0xe0, "gpa10", 0x1c, 0x30),
+	GS101_PIN_BANK_EINTW_NUM(8, 0x0, "gpa0", 0x00, 0x00, 0),
+	GS101_PIN_BANK_EINTW_NUM(7, 0x20, "gpa1", 0x04, 0x08, 8),
+	GS101_PIN_BANK_EINTW_NUM(5, 0x40, "gpa2", 0x08, 0x10, 15),
+	GS101_PIN_BANK_EINTW_NUM(4, 0x60, "gpa3", 0x0c, 0x18, 20),
+	GS101_PIN_BANK_EINTW_NUM(4, 0x80, "gpa4", 0x10, 0x1c, 24),
+	GS101_PIN_BANK_EINTW_NUM(7, 0xa0, "gpa5", 0x14, 0x20, 28),
+	GS101_PIN_BANK_EINTW_NUM(8, 0xc0, "gpa9", 0x18, 0x28, 35),
+	GS101_PIN_BANK_EINTW_NUM(2, 0xe0, "gpa10", 0x1c, 0x30, 43),
 };
 
 /* pin banks of gs101 pin-controller (FAR_ALIVE) */
 static const struct samsung_pin_bank_data gs101_pin_far_alive[] = {
-	GS101_PIN_BANK_EINTW(8, 0x0, "gpa6", 0x00, 0x00),
-	GS101_PIN_BANK_EINTW(4, 0x20, "gpa7", 0x04, 0x08),
-	GS101_PIN_BANK_EINTW(8, 0x40, "gpa8", 0x08, 0x0c),
-	GS101_PIN_BANK_EINTW(2, 0x60, "gpa11", 0x0c, 0x14),
+	GS101_PIN_BANK_EINTW_NUM(8, 0x0, "gpa6", 0x00, 0x00, 45),
+	GS101_PIN_BANK_EINTW_NUM(4, 0x20, "gpa7", 0x04, 0x08, 53),
+	GS101_PIN_BANK_EINTW_NUM(8, 0x40, "gpa8", 0x08, 0x0c, 57),
+	GS101_PIN_BANK_EINTW_NUM(2, 0x60, "gpa11", 0x0c, 0x14, 65),
 };
 
 /* pin banks of gs101 pin-controller (GSACORE) */
diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 6b8ee7c3905d..03dbce29104f 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -679,7 +679,6 @@ static void exynos_irq_demux_eint16_31(struct irq_desc *desc)
 	chained_irq_exit(chip, desc);
 }
 
-static int eint_num;
 /*
  * exynos_eint_wkup_init() - setup handling of external wakeup interrupts.
  * @d: driver data of samsung pinctrl driver.
@@ -728,9 +727,6 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 			return -ENXIO;
 		}
 
-		bank->eint_num = eint_num;
-		eint_num = eint_num + bank->nr_pins;
-
 		if (!fwnode_property_present(bank->fwnode, "interrupts")) {
 			bank->eint_type = EINT_TYPE_WKUP_MUX;
 			++muxed_banks;
diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.h b/drivers/pinctrl/samsung/pinctrl-exynos.h
index 92bf8f0f1eb0..223f1e90cd8d 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.h
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.h
@@ -245,17 +245,21 @@
 		.name			= id			\
 	}
 
-#define GS101_PIN_BANK_EINTW(pins, reg, id, offs, fltcon_offs) \
+#define GS101_PIN_BANK_EINTW_NUM(pins, reg, id, offs, fltcon_offs, num) \
 	{								\
 		.type			= &exynos850_bank_type_alive,	\
 		.pctl_offset		= reg,				\
 		.nr_pins		= pins,				\
 		.eint_type		= EINT_TYPE_WKUP,		\
 		.eint_offset		= offs,				\
+		.eint_num		= num,				\
 		.eint_fltcon_offset	= fltcon_offs,			\
 		.name			= id				\
 	}
 
+#define GS101_PIN_BANK_EINTW(pins, reg, id, offs, fltcon_offs)		\
+	GS101_PIN_BANK_EINTW_NUM(pins, reg, id, offs, fltcon_offs, 0)
+
 #define ARTPEC_PIN_BANK_EINTG(pins, reg, id, offs)			\
 	{								\
 		.type			= &artpec_bank_type_off,	\
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 0094b7350b98..05d7abd75af2 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -1165,6 +1165,7 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 		bank->eint_type = bdata->eint_type;
 		bank->eint_mask = bdata->eint_mask;
 		bank->eint_offset = bdata->eint_offset;
+		bank->eint_num = bdata->eint_num;
 		bank->eint_con_offset = bdata->eint_con_offset;
 		bank->eint_mask_offset = bdata->eint_mask_offset;
 		bank->eint_pend_offset = bdata->eint_pend_offset;
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 5390c6d1d7a5..0a8c51c3ff8f 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -141,7 +141,7 @@ struct samsung_pin_bank_type {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT control register offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
@@ -176,7 +176,7 @@ struct samsung_pin_bank_data {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT register or interrupt offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
-- 
2.98.0

