Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466187;
	b=BI/S+hTl1e58aNP4V3mFXb7kd0bMH0CyL6uPpqEaaEEVyaGnZsdBGDUXqyG0dwWuNHGC
	 wWmT6Ozg9KHWqO2gnrRjqpV15Q4D4jSjKOM0RLJgZOa6f9YQ+LF1aMgcrUOVOe3WfB7/+
	 nJk0mcb1zKk2ZK+UrUrRNQ+Vw5l7Xl3/syZuYaSZtJUqKjfUCnnXwuhDcWug3/WOWZCOp
	 98q8FeS/ITIOfiMR0FG/3qLd1+40im3JfjRYyAo6WylPXz7Dj6qhHKPGXCNAjCeLx/Pce
	 eRW7ZWd71Mq6kS5GjQ+BHMT0/s2ynI/n1I3ISpyrbn5EQpUx9E3vkqcg7OfBquvhL+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
	b=YOXuDq5IRNgtJV7FPxciMylHdx4hllXfhu7i7QO/OY4fwX7ExXQ8C6t+UOCHLdrLaIUI
	 qXIsueRyQGjZTZEGSCpo+QZEwklqvXolfs2hcsIP0tPYD6UdoWfdfxQUehQiQ03qx4J4A
	 xja80kaSjB/QhdUm9CAxoYbItL2uNKD9b01XkUF3D9uQRYgVOYup+Ju0cnRYONP8vSuRU
	 0HSYVgQ1KXahtxOVyhpYmjqQ6H8j0INOdGXTlOxfkzS7vF0La5uyVNRMNw7gTXV5e5Fvl
	 ANUmPrznrxS54t686V5nTjgEjgYscrd5qT4D27gXnYFFp4Drb2c8ssAeM6uLvPnQc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9245060A2633
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 00:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9245060A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd81927addso1607395e9.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466183; x=1798070983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=ebrqinVB+D3pR6bISKFRDzkCVsUBGelvQe/4FmpdDAL0HnsJ50XOpTZu1et0JER4Gy
         sMbMPFSgQ2YWqRtH588roQqRkr8/cMiPprzhFwnOBpUYgfqPAGt2Ne7dbuK7sA1/iETy
         EV11iwvnynDHq/8MPtUcxtNXHf6Ap1X5EEcChCzFV8+d0X65JNTbFBCpZhEHBOYk9ZqH
         XQhkCUFtxCUlymzy9zTY5D4luM47DT3ezwjJqOek8o5vRRWOk4rU/8HtxOKifnv1EK5I
         LfzccuI/7/ZnIqyAvtjJd7ZPrOcvIELZH0LoCd6Lc413oJXYRoH1pOydtesnEtj7/VQ1
         +wBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466183; x=1798070983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=HIrWUVlg9nM9DA7azBmrC+5LO/aVJI4JwfRho4O6djtqbx9KsOCoFwspwmoSusyU0u
         SP5MFrJispQLiOIX4ZP7HfmHND2/xt8KMV+OAJM9mpGb0l24cWfFXiskqBrPAzYXwA0z
         TZOvX2xVI0HD4iCE5HhBD3gKt8Cl0SGI/yS7Pxt4zcPl4PZb8ysGwXwkqI8HU+oPj0l3
         Pddnze/Sc6SxfgH1bPFhi0dcwX18F7AkW8QH8pqQwXhbXxnyp/6kiZ87mu0L/IC5Wukn
         dcEssiB0jHW095I6cWzUOkuIo8S+x5mkGoETzoMeHACbtFX6ddMLYXkEgypK+V/1qtq5
         6q3A==
X-Forwarded-Encrypted: i=1; AL+hErH4zQxnCuV6WuxNvb9qcjESDLfiUF+1yPXyXEpBAQnfgJ6+MwwiKz8rQThRGdBLoc4gQEae39tGRx6IQiiARfAplw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9SidZUOu1BM9OQ7aPWaysCa0J5K9BlxOytx07XcNzcwuQf2od
	13Tai/vjdyjs3os4IRE4CFslS/eFb67ZXXeBqmKys4V3KR0Pc4vFP9/R
X-Gm-Gg: AZFdTZfSYV5zAvUeB0yp0npi1ICBJz1L6DNs9zBaFt6upDWEcPNXGeaZeQeFpatCtrj
	9TcHUEQh3OGsKPxTA9NHxc+4+KKW0dYBQ36rjBvzWw5OnB+om7peDBZ/xWfOgyRjdHD9+bG50G9
	XfDCiJi27IP497Hr7qmRz5wM0Ew9HRQRR8blMQZvRf2Owpc/5ibgQPMw+veQFjOl+3mEfVjaoC7
	9jTTmTmDwEFuaWnCR3hLxUs/Lis5Odry1p8YD2ovJBc2eMhJ7Hw3uEQZJBXQBwzBlFqmcu8zb7X
	K+NEVooRCwRRX1twEhtZZOsIFTLB7gUWT+K3HWXM1cbkEDqxT1jpXNVEegRoisUSmuo5f1vvsCX
	3TicBxkpewRyqzpDpt+ynjHbuGj4jh4Pi3gwzSkQFduHjg6ck0i60yvSvKeh6d06BtCrRaLPZvX
	mx6G9BpIwXZVWjYItz8FIWzw+gKf4E8rLcdiNGJCP9kYrYPBQtp9G3oAYQZ/JI7Xc7abzodJxBL
	6WJoMeLLbTfXmEM8+Wn7Xh3q7VpZ9rJTAt+Q7zaYJWJo4uwGBaP9XR9KTWVnQRSsEX6lpkOIX9K
	i1oteCXbUgEDW8xaTjrJI+HQPiq5U9HU09sG8I63EBct6bs+iSd0v2Ltm0HNO8WYppagiAwbERd
	tNVtDArylRvYN5ZJpnbw1qK4A9Emd8VPujT5VLjDXmaviDgazGiuBFxU=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr2623555e9.3.1797466182747;
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd928130efsm69272545e9.0.2026.12.16.16.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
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
Subject: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:09:24 +0100
Message-ID: <20261217000926.2255516-1-virag.david003@gmail.com>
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

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..f62e3ed82257 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -24,6 +24,9 @@ properties:
       - items:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
+      - items:
+          - const: samsung,exynos7885-dwusb3
+          - const: samsung,exynos850-dwusb3
       - items:
           - const: samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
-- 
2.56.1

