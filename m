Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471112;
	b=KBlx0Ivh7iWY/v/APSyfSH9etFCmR+zDCyPP+vdgu/sCTLRTCwfC5hQTBvWwxdrj6hWk
	 sqbjGJo6DOCnt4G4TaAQquwRXw2JT9yBvpgYph+h9s2y8076S3bvUcZxLHFMOL3BBs9u1
	 tgmfLLLrCy0/nfoBt+SD+5mgp9Wv9Q2+UAInJatEkGXD+FHhABCdW3FN4CNt8E5zSa3id
	 V2gQLzw5JM5nh6OLr2v8ofqjhPPKmv9Fr7SYeaYSTKgIsO9GAALA5liDrYHFt+MRhm0fq
	 8bditlysim7hpuaeZU4pM+hLyAj6sgZkqjn3KZFUfdfsQ/CVzekavrjjBFLYNgKJkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
	b=jp76ZvT3kKwO8m5RC67RKBm7Oix+CDtXR7oiqx+5ryVtCs3Jt7WjNe+J0aqbk00nPRW/
	 Fl9oKC13FE9io1SZNWrQ4HJZt3yPoVKXLYyFrIg9aJhQ5ElJgeBV+Yc2Mc//I6crcRuSv
	 DDNmSr0Dx0u+i7rff/AbD+sTAh6J9z18q4oDtxKkPEyFnxLvpAOEkM4KOFIJw2j4/wXBq
	 XizAdKVy1qg3FPvkUpeuxslGkPAQWt9du64fSPmIEhdTz2mDT0mgs4jy2zrWTfbVQ/WtR
	 qnX+W0Zn+bpA65hgb08iAEZLPe3sXdCSr6a6RarXc4IqNPOJWKsPiRX2XaT4EiFZXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JjZAFm9/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50DE606A321
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 01:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50DE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjZAFm9/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so1777975e9.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 17:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471110; x=1798075910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=JjZAFm9/+VA0qwyHMljomMo8vVAby8A+BRLuRhBlZoRwJiovYuJe9p4gP9kbZVQ3Q1
         lcWG1VjSKd3FeCKUlUgJkKV9Y+IoBwX8+v5teVhmRIV5G4quZhRIKSftP5WMIXZv0HsF
         r5lEzLMkEIpn89jcLhSQoM3WQ0KtqeuHwuLYLctRwRBzEwU5pgDrBHlJWhTFQG6xBPla
         BT8J1/1OTJB0SvJtFPCn+PvHzE+7qmjzP3JDWXY8y7KEo5LGdfMh0ER7r2AE2Jbizq2e
         3qPc3Rthdjt4Yld+dt6Bl82FVZ7zJQDJRMUpml0cnZhYdhPvUSqkjptEw69gAy4Lb1S3
         BTzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471110; x=1798075910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4TBHp6ywv8WUQBEjYBpzwlvwxfgHzcvNeA6NQ9tu14=;
        b=CkL+oI8wfUVriKGkilqxaB1Y1G7CfzFNfed0JSvl8v/sOOR/9rOVwiESG3Sgg0ShML
         Ek0wMmP60UbiZP3O1OInAXbnL2stfWifYnaZpnAn8ozChGCcrPpiNcmfJVLYNkpUqXHs
         pU9ymRf6PupwiDJtvddoFX5cnxlpAtmH8QYuM+qwq0xibk2ciWC+GLTZBkGw8tk88RaF
         0PthNJRsRJeSM5+recvH1nXBpU73Stb98VADVaVmO0ATMO23/RentWMWc9sFa0TN8Xkt
         GsXJhLs7wCYRHsfiiYJ81nrq/7iqwrTuFeVF4wuL8AaOXLi6qD3r2msQ+33G2ZODzZyL
         UY2Q==
X-Forwarded-Encrypted: i=1; AL+hErE2mAvRfE/A69+ix5zDdJEiZ6LKAMxbimMHJAtimqoNRNmoIXgyqGCF/xbAjL1MayDBiEMo4HxN4epDMrUhBAM4Yg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE96QGNsdcp7WOneRlPauKR1yJqVbpWmo1ZCFYmcHKHQRaWB15k
	RWZVH/ugwagnGV3XJE+GvAtrvfwl/Azc6to+dhX/qemSw8nCxsPHb6pu
X-Gm-Gg: AZFdTZeCqV06sJF/0aGEl877AfxdaQiOKX6QUF+mmZhg3XUQbw6hsedI7ul6xxXYpMa
	T+GNoOvcz7Xj7gk1AonvrBfFETS68OrlMilkNLRvyO18N7It0cDnCi4/enYpzq0RVyV4iBoTAa9
	48U2LBWGx4FNzFY5lGf8Fmuc3kjBVR1cmZTJT1IgcfOb4eFr/iIZilKhrLdAK/1BFJZduA5ax60
	pkPbyKld+/mwZpNOz3QN9yKNq90mSOS5UbOxmACyKBc0B4Lbju1XNHEDH6ygnBm80a4pZzosIvI
	1ugkwmMv/mkAG2sUyyGsyUjl5WntbwbHQiXl6fBqujz9R0zQW+qxke/Guk4/bfnOVa4IKMQH/LB
	fdG8ndVypzDJOjbX2X3xSpLI1ZkKFkoWfDoBtguvBX6SFlLoHAcbrMSXMXCmr/hk8glp0KyM6Zo
	oFUxIBXkBKqe/KKKWJWmkFXHMyxlojolaWWupAcew882fxjfSJgJe2EBsoqO6V6z01nC2I24DSn
	Pg4U3kV7y+6Gih0YRaZhi2cv7JljHtLCbGU7/aDbPbKV20QhC3q7DAcwuqY6KWkEyp4ZO+oa02t
	We9EkyRXmfjhboX9SECIX+XmrNNUrfwAK3EWFaKq+pEmaPHH1bNVTpJ9DabvpPgF21kB5ybXvFP
	li+QjBmFmmxqJ/KDAUzeEnBcb/tMbP3jpPBEs2yBnjG4Z6uGIWyEHIvXr3wAtRtTt3inYAAw=
X-Received: by 2002:a05:600c:8b58:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd9e0faa82mr4888875e9.35.1797471109965;
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:49 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Date: Thu, 17 Dec 2026 02:30:32 +0100
Subject: [PATCH v4 1/2] dt-bindings: phy: samsung,usb3-drd-phy: Add
 Exynos7885 support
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
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-1-ffd69bd78024@gmail.com>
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
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

Document Exynos7885 compatible.
Exynos7885 USB PHY has two clocks (ref and phy) like Exynos850, which
are already described in bindings.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
---
Changes in v2:
 - Add Reviewed-by: tag

Changes in v3:
 - None

Changes in v4:
 - None
---
 Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
index a9af03066d8d..b258c6597700 100644
--- a/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/samsung,usb3-drd-phy.yaml
@@ -33,6 +33,7 @@ properties:
       - samsung,exynos5515-usbdrd-phy
       - samsung,exynos7-usbdrd-phy
       - samsung,exynos7870-usbdrd-phy
+      - samsung,exynos7885-usbdrd-phy
       - samsung,exynos850-usbdrd-phy
       - samsung,exynos990-usbdrd-phy
       - samsung,exynosautov920-usb31drd-combo-ssphy
@@ -236,6 +237,7 @@ allOf:
               - samsung,exynos5420-usbdrd-phy
               - samsung,exynos5515-usbdrd-phy
               - samsung,exynos7870-usbdrd-phy
+              - samsung,exynos7885-usbdrd-phy
               - samsung,exynos850-usbdrd-phy
               - samsung,exynos990-usbdrd-phy
               - samsung,exynosautov920-usb31drd-combo-ssphy

-- 
2.56.1

