Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854046;
	b=q4G586cr02VO2fKhFrxpoexSAGg3YwmcwmERIeSmAgwiOOOhEyJJN2qS/TmF5KcvgYa+
	 PrX8mxBQIFtqdPfDnWQnIK4hXFPFDDoNHbHOf3PyqyuAI+zDxqoRkGj7FftMuv1T4khTV
	 5iSplSYL7vNRiOXzzcfiwh3qGg3c4JeZWeAMkU8sHxJRLvDPozP7EHIkF6epFde7xwXQg
	 07WNpt2udntb8jeoHieUpkqbO3gqg4dV3ceVngvRe765vV1CUfheRfUUgrfrq4lf8f+ao
	 JlrxhgVo9vwlz/xqb8aTZpAdzH1CxqgbrM5Nqff1hysE1F8ZGz5JFM03RaASj7yAVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
	b=p6Wo5BDCrFqfc9HetSv8ySojyB3fBaOg7IwQjzDEZu1Shloa+f4kUnnUnpOLzciAMaWy
	 k6uPdGO+/eut6sMPYqffj5aWzCrsvdgumxQ6wN8FIH/bO7eJRbkpqX8n+cU9z0qtDt1Cr
	 5YyoHqnIft4OAFHYsAoXIjun58lAQtJSnJeNiIxkcugEqhwyaflW6vCdrg7y2NTii5vS+
	 l7hTGXWLLhhGI0H0Q7oH2yfMYwkJOkK6Azp6+mSFl6cDyoiSK4UpmN1rzUXxCzpChr/x1
	 /AOdfT+bKdB2Z96bvcNfGK9J94mGYG2gPCvpOlrOsVkiGA3pRefceTqcMD8xB6zTp4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oVV2DVOx;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B3D606A333
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 11:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B3D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oVV2DVOx
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so5604131a12.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 03:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797854044; x=1798458844; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
        b=oVV2DVOxq8TI91Hc1T9CuHCK0M8s191pRVq2LrnqbfRXeVe5cJmFGDXOKWmes6HHem
         SqihF4Kly4p8geau8ZaWJbF/d7BcieEBvrAzT7tUqq0U5CFWhgsMH3UqV6VeicukNY4H
         MKu1S3ccEKq4pJmzr3mbjsLnDFK1Tya/9SXDq9A5qF1JvtIA9jHql9k2MdQrevXaqou0
         HAhq6L/8D7n81VwFBcr+U9qopDjkziy6hFsIfuMhZt09YEEn18yeuRz8z9j2juSwTIL6
         Gua4VzfZ78uZEYqA68UvzOdY3WBpL90nEqH8WvTSM5AeayZVISaK8JpJaJ3PA2X0qiPq
         T/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854044; x=1798458844;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
        b=lXSkL+4kuGrXFoEwQNX3TzGGqWiXlkenUoj6MhbZPuE/SoqTv7FC3+/SQ88QKZvCyA
         nxFSxZLlNWkR4bnE/UwJ27MXrHHMlNrJq8O2K9SlXtctf8TotXNNMpOiYFSmQ+QbxgQE
         x9wQ1m/06r0bkqzsXUnUZjTzgS4CTL7H6A7sKQGVUXTZRYCEi98+4MUQzCggvCgj8ZLb
         nv2jXgsGAwbUVrAcUo0iYZDJTVq3NVXTb7vWokeeWsoTqCy+C33MaK4NwikxSkHvcryd
         /YE5yO94SJy3BhwMeoFolSvthLubOHxeUnNN7BfEa900hwchAmugeFE3GEm7j5wxYzjE
         qnNQ==
X-Forwarded-Encrypted: i=1; AL+hErER3bOReZbpR5VPU3Cnz3fGqSBIYgb3PTBYO/85AySa6HsNL0JhgtikUwfAODKAloQM0iwOx6+o6tGiKgyL10rAlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHycWJKZcYPjIvCHxv2CyioEDG+TlgADxyIAdinIPjuhrI/P/Df
	nmEkKr8INzFeApFX3JFyVv52kI9IS9p2r8l9uQBA3l6y0EEM4839Zf4MZ+RuoNubcF8=
X-Gm-Gg: AZFdTZc8J35tCvUhnK3+oZpRApgvltfwQ4VGAmnd3zxcuaaM0uT8PlK85Sz/LC3r9xf
	1iyszb8yRX/fMtRtR8UDKo/ySWpFbjEOuddNbzEOSQxLtVler9tJ+HR8mB6INL6ddYluVaXAIms
	6hWL/RfpHvCHYA/BklQDxN5Z57RK0mshUFEZnEb0S3RPZY0ajEB5acyeInOAO1NV2L765DziQeE
	ZWgTss1QT2kTaugxvGCEoq/52Rr9JUVX0SO2ApSr6wEvO4qz7jeuVWOaf794vtM2K0VxY5edvkh
	AvToEd51Ea2l1peW/c2OF5OaokwUl64CUnYtTzSqf/5NYOIkBW0afBgEf7G7SCGgl/qX5SAh7RM
	DUXuFybQ8BF9kdiXm/3Ka5Z3x6sR9xPR/qAjJRUFs+fpon0ICxuE5WOjNnK0kpT9Q5+MMvnBpvM
	cfrge0OMGhjbNLK71xoNIYKCYCj02VAsSnhbBb3Zs6UUidj28pS2sFf2G4PP8H9XXuygCGYXtPS
	2nLxRBUTmk3hbxAjcpVtp+Q1nt5xQU+ienLfExNV1hzxNC6d0OnvBcalFEnv+NqkLz8Rr6gOZZx
	WHws3iTlrbHo01nR1wrsAGanJHPt1z3bIkf8BhI0vdXu4hzsj6/Rr5F7YFtCnlaEFUhEQmdz8aM
	kmyk7GO5F+NM8bcArC7cWQse70SIi6R/aEBkDa7/vvEJWTx48R94LVGaLZXJlpso=
X-Received: by 2002:a05:6402:4613:b0:6cf:673b:a590 with SMTP id 4fb4d7f45d1cf-6cf673baa6amr2315021a12.31.1797854043886;
        Mon, 21 Dec 2026 03:54:03 -0800 (PST)
Received: from petegriffin.c.googlers.com (131.44.147.34.bc.googleusercontent.com. [34.147.44.131])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60b09sm1813773a12.8.2026.12.21.03.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:54:03 -0800 (PST)
From: Peter Griffin <peter.griffin@linaro.org>
Date: Mon, 21 Dec 2026 11:53:47 +0000
Subject: [PATCH] MAINTAINERS: Split Google Tensor SoC entry for Exynos and
 Google silicon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>
X-B4-Tracking: v=1; b=H4sIAEoTKWsC/yXMQQ6CQAyF4auQrm3C1CDEqxgXA3SkRgfSDoaEc
 HcGWbzFt3j/CsYqbHAvVlD+ickYM9ylgG7w8cUofTZQSTdH5DBxtFHx6yWmPFZDmz6SsA5VE6h
 py766Qr5PykGWf/rxPG1z++YuHT3Yth2TLUs+fAAAAA==
X-Change-ID: 20261221-tensor-maintainers-split-7f58f28b0d53
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Brian Norris <briannorris@chromium.org>, 
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4145;
 i=peter.griffin@linaro.org; h=from:subject:message-id;
 bh=wyP7l0/5sI2D5HNERlTse4ymbIkPVJGcYyLyVcOQOXw=;
 b=owEBbQKS/ZANAwAKAc7ouNYCNHK6AcsmYgBrKRNax/mUWSVHF5oyYy9aFjE32zTIAjuD18Rxp
 0WSQRcM8GCJAjMEAAEKAB0WIQQO/I5vVXh1DVa1SfzO6LjWAjRyugUCaykTWgAKCRDO6LjWAjRy
 ulNbEACSTeupmzE+yZ1MADTbEvBEhCrNK7Uhf6vrYwKt7iLF6COec972CrZ+y9KsrMX1qzKm055
 wuVffYUfHwkTBp3bMXUOPlODuhxZn3b+P07DHbnmNgNTdPyBpiLfvtNtrmX8jBoMgL9F7u9fxq/
 bO8geqE+z40eN6T9ikCjAA4FTRnMU/AFUdc0561cxvzd0DN7I/51Y/41ZK92xO4XPaBc6jmIlmk
 EwPM1rtCLTrzc96tk4vGjnwh2nkzyFNbojejbw5bjkDzSiSKvxC61KCsULAXInNzupYwR7HARzo
 O8HFIJFdZQ0eCx+6MyrZsNd0impu8GuLF6dZNVPYlAURhATTjVUjnn4Gb1oSMBOyT20KfYkdRSg
 BkbHXgotiW3qqn4kSkZ5qUzC7/pAV5qrQJcYXG/RWsskQnYkGjpKx2dNz2hkxdmHibGAvBh/Zi1
 NWYz2cqtSjbZXhLUHI62Lv/vvzCILJOasQsKNHIMVgCT1VRh1u0Nr8Cu49FZx6RxlNu2pw9w97c
 m4owjpH7FQCd7F88hEAzW4y9H6DGL6MkmST7PztI5p6V1n/53IDdxGHLzaoybC8Y6lBKcz4nr4I
 IHwMkAu78qRxqOikrIraBPYm+sTa5Lxl6faubo3XnWMcUgywnYvkm1lH8OlwWvzu5jsE2jXGJRN
 JLFES4BW1Pi4Udw==
X-Developer-Key: i=peter.griffin@linaro.org; a=openpgp;
 fpr=0EFC8E6F5578750D56B549FCCEE8B8D6023472BA

The first four Google Tensor SoC generations (G1-G4, such as gs101) are
derivatives of Samsung Exynos SoCs enabled via ARCH_EXYNOS, with device
trees under arch/arm64/boot/dts/exynos/google/ and patches reviewed on
linux-samsung-soc@vger.kernel.org.

Starting with Tensor G5 (Laguna / lga), Google Tensor SoCs are
Google-designed under ARCH_GOOGLE with no Samsung Exynos commonality.
Keeping both families under a single entry causes Laguna patches to be
CC'd to linux-samsung-soc@vger.kernel.org unnecessarily.

Split the entry into two sections:
- GOOGLE TENSOR (EXYNOS) SoC SUPPORT for gs101 and Exynos-based Tensor
  SoCs, keeping linux-samsung-soc@vger.kernel.org, the Pixel 6 IRC
  channel, and narrowing its keyword match to (?i:gs101).
- GOOGLE TENSOR SoC SUPPORT for Google-designed Tensor SoCs (G5+ /
  Laguna), routing patches to google-soc@lists.linux.dev instead of
  linux-samsung-soc@vger.kernel.org and adding a google,lga keyword
  match alongside [gG]oogle.?[tT]ensor.

While at it, add the previously unlisted arm/google.yaml binding to
both entries, add nvmem/google,gs101-otp.yaml to the Exynos entry, and
fix the C:/P: and F: entry ordering.

Signed-off-by: Peter Griffin <peter.griffin@linaro.org>
---
Hi folks,

Now that we have a dedicated google-soc mailing list, split out the
entries for Tensor SoCs into Exynos-based and Google-based. This is a
follow up to André's patch [1].

@Krzysztof Can you take this patch via the Samsung SoC tree?

[1] https://lore.kernel.org/lkml/20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org/
---
 MAINTAINERS | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075d1..edf82c16944c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11594,28 +11594,42 @@ S:	Maintained
 F:	Documentation/networking/device_drivers/ethernet/google/gve.rst
 F:	drivers/net/ethernet/google
 
-GOOGLE TENSOR SoC SUPPORT
+GOOGLE TENSOR (EXYNOS) SoC SUPPORT
 M:	Peter Griffin <peter.griffin@linaro.org>
 R:	André Draszik <andre.draszik@linaro.org>
 R:	Tudor Ambarus <tudor.ambarus@linaro.org>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
-P:	Documentation/process/maintainer-soc-clean-dts.rst
 C:	irc://irc.oftc.net/pixel6-kernel-dev
+P:	Documentation/process/maintainer-soc-clean-dts.rst
+F:	Documentation/devicetree/bindings/arm/google.yaml
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
-F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/nvmem/google,gs101-otp.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
-F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
-F:	arch/arm64/boot/dts/google/
 F:	drivers/clk/samsung/clk-gs101.c
-F:	drivers/phy/phy-google-usb.c
-F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
-F:	drivers/usb/dwc3/dwc3-google.c
+F:	drivers/soc/samsung/gs101-pmu.c
 F:	include/dt-bindings/clock/google,gs101*
+K:	(?i:gs101)
+
+GOOGLE TENSOR SoC SUPPORT
+M:	Peter Griffin <peter.griffin@linaro.org>
+R:	André Draszik <andre.draszik@linaro.org>
+R:	Tudor Ambarus <tudor.ambarus@linaro.org>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+L:	google-soc@lists.linux.dev
+S:	Maintained
+P:	Documentation/process/maintainer-soc-clean-dts.rst
+F:	Documentation/devicetree/bindings/arm/google.yaml
+F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
+F:	arch/arm64/boot/dts/google/
+F:	drivers/phy/phy-google-usb.c
+F:	drivers/usb/dwc3/dwc3-google.c
 K:	[gG]oogle.?[tT]ensor
+K:	google,lga
 
 GPD FAN DRIVER
 M:	Cryolitia PukNgae <cryolitia@uniontech.com>

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-tensor-maintainers-split-7f58f28b0d53

Best regards,
--  
Peter Griffin <peter.griffin@linaro.org>

