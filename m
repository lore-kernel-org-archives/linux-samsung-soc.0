Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.180.250.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124851;
	b=zt2RjsX/x/VBbsAjxTv57hVWh31aAl30TkSJETM1Jz0Pb11NdEcib8QmOSSRrWm8Minm
	 iKN7YyoeIEVps8HBNNOt3Zbp5gPBBwNhZnpJFpl5QqPXKgBhaDar+bjgNr1MvDjkOxk4/
	 I/sYbKGKLUQQKt+3y5aHrTFkyqikX75Q2CszGZFJ88PkhUO6yhRXCFf96i6fZpAqw0xhg
	 xsSvEvHxa2DmaPe6mZWQK7GY0jTGjHDQeB5vDSSZQWZHBbinUpmwS99Wx0Ab87Ct+Y7RH
	 LnOGhi2rgWfPRRxf226T26yar481oBrw1N8yIIsQNiLPjuBfzRxVQkYM1iRIUmZrx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124851;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=gKmsRkTnkulJ9u2Vvqx1nPAFcTZ5fIXRkygF3sjtAfg=;
	b=3h7/LfMBpZWYEpB1wxeHizqwTc68PiX960BaKyO/1QVT044zXhML87b3yBv6WjSl7693
	 2SNmzP9AoBEh8YDkU+3ZXHMDUXZ4W6Vid52DrkKoqzjL530cnFxp585Ru6wzgQbZ4jSpt
	 NE9lCl3ZvqyT7BLwkFK9Wd1yu0ohWidWWiGKt10RKYXZfdXSCVR64wgsNx3QiS/g/F2a3
	 xaPViDVx60I6Ifdlti0nd65mIO8epxYlKp+lJy5QEgPuu/Jrwm4WFmdAvlgW9JAcZCM7l
	 yND0pa9q4DMou2j+NkcRkG5xoFCIlDYnkrNkafG2+cSx/qbWLmnXej+5u6tOuihR2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyl.ro;
	spf=pass smtp.mailfrom=nyl.ro;
	dkim=pass header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=tPNJL6z9;
	arc=none smtp.remote-ip=81.180.250.69
Received: from nyl.ro (nyl.ro [81.180.250.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93227606A320;
	Thu, 24 Dec 2026 15:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93227606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyl.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyl.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=tPNJL6z9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gKmsRkTnkulJ9u2Vvqx1nPAFcTZ5fIXRkygF3sjtAfg=; b=tPNJL6z9zIlsFXoUA7hJ5+C7ym
	J6e026/jjHwCU8kjYpQp51wITmdBh1G+0Uh7mIEOYJVa5HSnXdP2o6fPEaeX7pD8SdeZ34P6x9kHr
	H00QuZ6iU5HmTOP2+Iy8en/7j3/9xA5LCP/YP6K08nepO0OJt9mkupxUCN5RPA/oRwijV+foreyzU
	y7Ymp2puNsFHiCvjckdZW3hWU5OfzZoNPKQzJlV3XHBv/Gch4TGUiI2OvPcl6gIEyK0qNPyb+uE/1
	7wpaeQnD3w9gueavfnN3OHXITKwF6I28fVQyfQlKQhyoLnrtEdUJ/pZWjfjzyB5F0Bwn7PlJHii9V
	d/HAJI5Q==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPb-0000000C5PV-4Ap1;
	Thu, 24 Dec 2026 17:07:22 +0200
From: Nitescu Ion Laurentiu <me@nyl.ro>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Tomasz Figa <tomasz.figa@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nitescu Ion Laurentiu <me@nyl.ro>
Subject: [PATCH 1/6] dt-bindings: arm: samsung: add Exynos2400 and Galaxy S24 (e1s)
Date: Thu, 24 Dec 2026 17:06:46 +0200
Message-ID: <949198be008452dfc94595f9cbbf461a6dedd9b5.1798121855.git.me@nyl.ro>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - srv.nyl.ro
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - nyl.ro
X-Get-Message-Sender-Via: srv.nyl.ro: authenticated_id: me@nyl.ro
X-Authenticated-Sender: srv.nyl.ro: me@nyl.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Document the Samsung Exynos2400 SoC and the Galaxy S24 (SM-S921B, e1s)
board compatible strings.

Signed-off-by: Nitescu Ion Laurentiu <me@nyl.ro>
---
 .../devicetree/bindings/arm/samsung/samsung-boards.yaml     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
index 40ccfa7fa0ba..88b7507c01cb 100644
--- a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
+++ b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
@@ -45,6 +45,12 @@ properties:
               - samsung,g0s                     # Samsung Galaxy S22+ (SM-S906B)
           - const: samsung,exynos2200
 
+      - description: Exynos2400 based boards
+        items:
+          - enum:
+              - samsung,e1s                     # Samsung Galaxy S24 (SM-S921B)
+          - const: samsung,exynos2400
+
       - description: Exynos3250 based boards
         items:
           - enum:
-- 
2.56.1

