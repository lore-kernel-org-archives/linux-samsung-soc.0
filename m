Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467403;
	b=itJo5smAgrbMDbru52ip11UFjs+IZtGmWUyOCw4C9K+1zS0RdhdS+wxL5ZAbuDs4v6da
	 fyDcEuU0jmWZEGQs0+n9BuPhihrcct8+ltqM0m405hNl8IY/o6uss5OvkblPVv4MQ/gQl
	 HGn9NY9x4GCPZRZEH9usKnpDjuS0OT1TP9jQg3UmeZJiSMFft15tPVPnEVNAuTdSbRiss
	 ++Qt7NIit5mcEiWwxduPY/u7K5ZsA1jAuG6C48RFrBQQ2Zmo3eDaHFvY+U1SiHL46DBBG
	 RVN6l7cQ3hU7rG4m/SMry4toTq7O2JM158HsO6Gs6hQkL7Zu7jqXbWDldRvhLTRxoOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
	b=RSy0TssWrACMDbl/F+41mhMwV5U/ydfYRgLLCl21LqciMSy/ymzUXAI/t4IdEztjB1tK
	 /7flfP1uK3n6ZxHHiLRIW7vb1r3l8njrwzwQi7sbu10iNE/H3NUNj34Vbc2zI1izLnRWY
	 EMbQflZavwjOk+2ftpLiv9/4v7M6O/WNy9tYObBYiw3YZF6kGlMgpWOtBtfHPLKsWInxA
	 8FZlpc5el7GwNpC+l6VeDjQmEG/TEdM0jVF7AUq0ifQCks6LEBt2B4d4CfEFIluxGBacy
	 EKXUayOHVSnIqnOkfHK/MR5giQrlLFwKzrtre3qcv/mmNtk+mzOVl2daIPa+zfxVc/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D95606A32C
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 00:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D95606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnWkDVCC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so1361345e9.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 16:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797467401; x=1798072201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=RnWkDVCCLkR9Q10KUbB8HwW/SbSHeq5/ev5ZTUTnvwpcQAz+iI9+enCLJHvYzokMKJ
         a57Q8sW/zZ9LucCsNkv/8k+Ur+oD5LeZf1zrpVKOLMR4eCgzZMUdKPaUzRe/y9llIrBO
         kT//4wOlQmcw/nhos7rpS7x+VqkUlBAXQqX582aUiB7WlWpw/0LYp6jZxzfT0b8lzmOQ
         J7ft5TnHLmparfV2LTIZAT6LCWD7u3ncmSaJAT+dofXt4wuTLmO/+IEVryn4eZ0Jlp9l
         kzQiH7viPyr6s+11Z6Hle4sy+cDgYcP/RGfo0+msJJvrOnmKOUXARIeviPCOu7ijNCzb
         YQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467401; x=1798072201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qu1MWWJ4v6RAh72XSQstLL0G/VDXiBYuzWLe50r/nVw=;
        b=aHpF1UIxqKOieNnArBgl5hOnSI4dG+pA5T4hVsXIvsK73aV7hW2v3N8nIl1RTmWbPn
         7bsW/RRY6xqzTSPrcvV0DJaxsJAkeIgEarYXjV8be294dcIJGlLornRBN+fwofpv2RmB
         SevO4Me1pogQ3l2OKxv2LNIM5jV2smLahwSWO16Un27kNznftoJrVhvWL325x6ToxLyR
         jiG4StBplJLf+oHnz2l/8oKGjSnEa7X5GDoWpnK11+tT8jcHN2MHcu3HSUxsdmZRxmiI
         PdmbA4VrikTX1tHicaqTqvd2z50UNGuu452UXhAhUyv01NgwXeUvrkEy1ujGFLsmlExr
         DhtA==
X-Forwarded-Encrypted: i=1; AL+hErEhZ1HiHHOBmmklKAguN7AzDCoFL3xnedjsjkr8RRuI5leInrDg1m2pDqNTn1VeSt4t4iBJErbp0w0vIEeDf/9b7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/NPqiLx8SQWRMOmn6xaWoaj6Md4Scxx7VZ4OK1m82NlkeyMD8
	PvElLZgQFEExGvOQgDDZ/OpIG8qVxu1hcaf/XszSWq7PMQhaZgWYqMgk
X-Gm-Gg: AZFdTZfF1T/a7R/hu/uq3/XMeIsblQ0h6Eq6k1MIbt0czaB5+K8ltLBTR1J+MrTkphx
	F2V7U0kTywbjHraJ/poU0j7mIrEAtlhycMSzx2476u+r6lxDnG/6mPSIi/OtHWn2Ygv29cyqQP4
	yypPEPBNBzrUerrK4tP6KHRwUjafOndIy3T9V/A9CrL2wJCqIWUOovUJBX6JF+R/RqT6sfnp0Uf
	iKEMzYe+hKQH0yjc5lpYmjAgQ5ozn+xwcbFQnkHvrZU04Lx1oMKgF6Fc/M2kNPbA8Llwf2Wprl/
	Uzjy/RyUhH0h9byKH7yBz0+HzaUnrIMc7U6xw2ByAm/wSPr30ATatWsoIxIZVEmEjkalScPCSlJ
	UUehXwrf7gAWgxOxmtg87d20HiXKfcfZc0Yr8VJCeA15GhB93ZOrCWLWSf2IxGN49AlylBJp5kY
	lYgFB2NkEu2aQGJ9PIPg9g5gjjGGpz/30zoXaf60knk7z/vbez7tx+jnKxJxSBMpjfgF1D0OH01
	YIp2lKc7uVEerWYtoi1pvyS1usfW/8ElzBpFEbSUNFpqNsQhkEPy70s2x4YkyytTw9grEydJjlY
	tKD4xO1z5nSuUMfOwhZFTciLWUKmSUk3A9QlSvTbh8THM5EJjHOZxMHujkbqfud10nvc91/sI4D
	+DnNNgC3RwE0CYMtGDaYjpk3SieSgmDx7lw3DvqCsM52oatgwkpGwOuwM
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr2570655e9.23.1797467401494;
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm234991625e9.4.2026.12.16.16.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:30:01 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v5] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:29:41 +0100
Message-ID: <20261217002944.2283070-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

Changes in v5:
 - Fix the accidental reversion of v3 change

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..25536859e5dd 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -25,7 +25,9 @@ properties:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
       - items:
-          - const: samsung,exynos990-dwusb3
+          - enum:
+              - samsung,exynos7885-dwusb3
+              - samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
 
   '#address-cells':
-- 
2.56.1

