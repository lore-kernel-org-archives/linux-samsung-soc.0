Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471113;
	b=s8P2iabJbWweI0JgWk/2Rtq43VvvAUdXj/hgmCldl29HU4Su+6O6R+q4Ay3IYmyvZSpF
	 6m3OffiToJsCgDYwrCZqH3JYOyIFrh1wzqEGLkG/ePtic1NZt3KsmcieE6Rorsj93ujQj
	 xIRhGuy463fOkjYKd+Rs0RAxY7SsjTWu6aIenf7koUczIWTFFro5KOkcY3rFuFiInXidx
	 vZIc0XV073PZkH5pV82Z4oit3KC+XpLidoFu1RBMR+ef3G/wQxHYeBVKLqOl0PsXXPdVI
	 UAkQ7BIMF0lL6Am0npfVoVcnJS70vtxoFspbL62FJoa9AVCEevdWxy2xSFRUz41ushw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fNxHxoWoUtxI+OuYcQQG2mmhY19nlP/SwdMbqxIHnis=;
	b=uVYk85jNY7hV5Ku9lk78AjC91uRrGpNhQYdDFGdYXaMI4hUmwGG0gtBJetMRArVGPs+m
	 qvwHnETIqCHDlYJrkNSScBFgi5grC7f6eJLAgXHKJnOjCfmztQ52FH6dfRH+vy5vJn9EV
	 +1YxN27xlPM5b93UdAVJqqieu3va5Z9asj5r9gGNdJMLzkp/C5IbmGobGVlDnXsJSjNXa
	 XkYOWQmdNRlD9fuqinve5euuIVWVtwL63f3Azp+lDs9tWJZ02M6o/TjwrQnqBcGqUB50j
	 j+3PVIDtSdqEZ3G0LaXgiseObH6DhbGANLUJPDBJiRHmBHqjhrFSWEEn3BhibcSnSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jusCxrtw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42AF606A32C
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 01:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jusCxrtw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd999df950so1725555e9.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 17:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471111; x=1798075911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNxHxoWoUtxI+OuYcQQG2mmhY19nlP/SwdMbqxIHnis=;
        b=jusCxrtwotJjvQ0VBt8ycvbWG4PSqngqjjVQz21dLoH5TIPvbnoWRJqAjwJ/ohG0NY
         MgKrviU5QUFUPXGIZHsLVpe40PvQsLaI98xIetR4lhAC2tfXQgGyIuZMrGSKEUlSZ/RX
         N52XdssQ7ED+CDzF4JIHsGuocc4C1mDRiQKfJOoUxgLTxa/8Z1VUmgDnjZAtwPmybHRV
         /QYlMtQ3OQ8UBV7xACsSKAoI6mgaRtiUToslFtOYSlNRqRxsT8klG8HaJwHDDIApGBEb
         HKwhxJaloOjdcW7MAhyW4wPFi82XNS5ruPMG4DpGTCLeWWIdwYsqjyTecAsGyqY9cC/5
         UjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471111; x=1798075911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNxHxoWoUtxI+OuYcQQG2mmhY19nlP/SwdMbqxIHnis=;
        b=1Ac3xPDX4RPF3R7pVwwWPOelulbkSIXbveSMWawfbHinxwEE+lvmCjarBFAwQl3mPw
         GYPlj93GUHFOZAMctAZCJEWe1WJtWTAxcrb+qE0uBGXPcLZYUfAPGFlDf6X3YZ+gDHc7
         KUE7xvFwstxEmlITH/ySHWNpPFQRv/dabFtw67a8dnKjXY3/ZDZDrmEQOn0mQGdJpoa0
         YmGiQqy9IQhbE0IiSA9Mr7hENo+n+fQXetwG5EfP+no7N9ac7+d3kWdhtVNiXMV2mN/O
         PuVghBDgwlXWLit67+wTFMCHJK0LDeIXAlcNt0FzE0R7qwDjeUAZg4B5KZD/5UqBKQII
         GtsQ==
X-Forwarded-Encrypted: i=1; AL+hErENIHfdDj2b2XaFaupLTnrybwHRkGPGbgJCL6AA0rYjGtVlJ2wJMbLUQFszH1fqoDmmnQ0N0M9PLjRt6GDIWotKLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuEcSKZDXbpAT5Ph5a8UZGkZBtT57FT+DFovpjGFTmTTjSF0Ip
	csopjlXbcKiDOl5zyKWPvqsTRxYvq0UOyO7q7bsrvBW2Ctls47KXKJvz
X-Gm-Gg: AZFdTZcGAwYnEcemMaVHsjdtXho0JGcDFKEd0V2XDFDTShOEp6O+fTZEZVqbFiY4XvU
	7838UOMO3lBAUBpfeoM2w88iLeUMIbjCmY3bmbkNv3IbrP3X5HrnNQkXTWnt0gy+Sa3AEL7rZJg
	0ICiqVO37suTSimN2/rhHOIXO0HAcp7kGFKJqVvLg/w5MGdQW/Wc5GsVGGeVd3i7le+EE1pm0KX
	GF+e3/q1pVONkh4+6rxKhAFmX3+WNR8g3GxgIfflcSmcteWFa8spU9h9K5bsnH1JnWzqz1QaaL8
	EJ67+/4llqkOtEXNMkpbERMWG2xn8yn2RE4jOzcu3rzmGGmlBFFDXwkjAMMq+YY5/G2FydhVjbE
	0KQGyENMXV/sn//sm6aJSTsjpCRfX5NR0WFI9J3iHlP88Rx6EDzoeLe9To2hceL1yzrlfSgs3b6
	tTptKZ3unDfkGs3mC+Qctg9aBTMvSr3t7Km+Z2E7tRNrp3VdvS9Pjg4fLraB47Z4yACaq5TcGDI
	SApMmxtTbasfPTd9dsnEmzHHN1v8gfYN8qREeoVHMl0reS51aHmIoEyC4NHNnPIJNnPzdfyoQP0
	j6JMlu29S48+HYJh739lOf48kiZUcLi3Y0RxL/pIVz9Ub2ZbHDyLPfD9f9KZJ9/CZgQn19sbDhn
	Sp1jN3Cs5HfkrdIhCCwDvmBmYjfq74Ln6vFQrW13LUCfFwnPW6A==
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr4477395e9.18.1797471111112;
        Wed, 16 Dec 2026 17:31:51 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:50 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Date: Thu, 17 Dec 2026 02:30:33 +0100
Subject: [PATCH v4 2/2] phy: exynos5-usbdrd: support Exynos7885 USB PHY
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-2-ffd69bd78024@gmail.com>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>
X-Mailer: b4 0.15.2

The Exynos7885 SoC has an Exynos USB PHY that theoretically supports
USB3 SuperSpeed, but all known devices using it only have USB2 and the
vendor driver has USB3 function stubbed out, so we'll only support USB2.

Apart from this mysterious USB3 capability, it's the closest to Exynos850
out of those supported. Unlike other SoCs though, this one doesn't set
the reference clock by default, so we have to set it manually.
For this, create a set_ref_clk_rate property in drvdata that can be set
to a predefined value to set the clockrate to.

Co-developed-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Signed-off-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Signed-off-by: David Virag <virag.david003@gmail.com>
Tested-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>
---
Changes in v2:
 - Use unsigned long for set_ref_clk_rate
 - (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
   error.
 - Add Umer Uddin's Co-developed-by: tag for his improvement.

Changes in v3:
 - Add Tested-by and Acked-by tags

Changes in v4:
 - Rebase on, and fix compatibility with current linux-phy next tree,
   and fix typo in commit message as suggested by Paul Menzel
 - Add Tested-by tag
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c    | 27 +++++++++++++++++++++++++++
 include/linux/soc/samsung/exynos-regs-pmu.h |  3 +++
 2 files changed, 30 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 8718e8f01e46..1b6c3e4cac0e 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -484,6 +484,7 @@ struct exynos5_usbdrd_phy_drvdata {
 	int n_clks;
 	const char * const *core_clk_names;
 	int n_core_clks;
+	unsigned long set_ref_clk_rate;
 	const char * const *regulator_names;
 	int n_regulators;
 	u32 pmu_offset_usbdrd0_phy;
@@ -1848,6 +1849,15 @@ static int exynos5_usbdrd_phy_clk_handle(struct exynos5_usbdrd_phy *phy_drd)
 			return dev_err_probe(phy_drd->dev, -ENODEV,
 					     "failed to find phy reference clock\n");
 
+		/* Some SoCs (e.g. Exynos7885) leave the reference clock unset */
+		if (phy_drd->drv_data->set_ref_clk_rate) {
+			ret = clk_set_rate(ref_clk,
+					   phy_drd->drv_data->set_ref_clk_rate);
+			if (ret)
+				return dev_err_probe(phy_drd->dev, ret,
+						     "failed to set ref clock rate\n");
+		}
+
 		ref_rate = clk_get_rate(ref_clk);
 		ret = exynos5_rate_to_clk(ref_rate, &phy_drd->extrefclk);
 		if (ret)
@@ -2142,6 +2152,20 @@ static const struct exynos5_usbdrd_phy_drvdata exynos7870_usbdrd_phy = {
 	.n_regulators		= ARRAY_SIZE(exynos5_regulator_names),
 };
 
+static const struct exynos5_usbdrd_phy_drvdata exynos7885_usbdrd_phy = {
+	.phy_cfg		= phy_cfg_exynos850,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos850),
+	.phy_ops                = &exynos850_usbdrd_phy_ops,
+	.pmu_offset_usbdrd0_phy = EXYNOS7885_PHY_CTRL_USB20,
+	.clk_names		= exynos5_clk_names,
+	.n_clks			= ARRAY_SIZE(exynos5_clk_names),
+	.core_clk_names		= exynos5_core_clk_names,
+	.n_core_clks		= ARRAY_SIZE(exynos5_core_clk_names),
+	.regulator_names	= exynos5_regulator_names,
+	.n_regulators		= ARRAY_SIZE(exynos5_regulator_names),
+	.set_ref_clk_rate       = 50 * MHZ,
+};
+
 static const struct exynos5_usbdrd_phy_drvdata exynos850_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos850,
 	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos850),
@@ -2985,6 +3009,9 @@ static const struct of_device_id exynos5_usbdrd_phy_of_match[] = {
 	}, {
 		.compatible = "samsung,exynos7870-usbdrd-phy",
 		.data = &exynos7870_usbdrd_phy
+	}, {
+		.compatible = "samsung,exynos7885-usbdrd-phy",
+		.data = &exynos7885_usbdrd_phy
 	}, {
 		.compatible = "samsung,exynos850-usbdrd-phy",
 		.data = &exynos850_usbdrd_phy
diff --git a/include/linux/soc/samsung/exynos-regs-pmu.h b/include/linux/soc/samsung/exynos-regs-pmu.h
index db8a7ca81080..73d9c509dae6 100644
--- a/include/linux/soc/samsung/exynos-regs-pmu.h
+++ b/include/linux/soc/samsung/exynos-regs-pmu.h
@@ -665,6 +665,9 @@
 /* For Exynos990 */
 #define EXYNOS990_PHY_CTRL_USB20				(0x72C)
 
+/* For Exynos7885 */
+#define EXYNOS7885_PHY_CTRL_USB20				(0x674)
+
 /* For Exynos7870 */
 #define EXYNOS7870_MIPI_PHY_CONTROL0				(0x070c)
 #define EXYNOS7870_MIPI_PHY_CONTROL1				(0x0714)

-- 
2.56.1

