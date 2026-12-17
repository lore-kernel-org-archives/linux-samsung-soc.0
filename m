Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546851;
	b=UaJaYY6c7NBwxQ9zXi6EY1EUQTwiDwzCCR9HqhlYSD4jbvoCWJdlcugJ6kngGUueClz4
	 YvRWZEt61klj0oFsodQaRQOd/jgDKqyoNo6+Ie0ibQXt+wuEtm8pLn2LfZUlVMssCmmFF
	 rimZGK0OawKG3mWdhEXeSb0JMbprC7YYN/s0hHIXdfB8btty+Svnl9/rHVeH9hsQQhQuN
	 hKFa11dLaUxl+9ubaTxoWyp8F6OgJMY/cOVjbxQR5l66kzH2ObD7HiJ7wT+HmoLDySMuE
	 5Qwp+CHrGGvN6j6wI8GVHCU8gh25z0DJoNlRNdb9Dy0Pbpm94fzMHUhkmdB9LtfdYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
	b=sWvat+0Q2cqejXmiuPL0zov0qQ66osGQn8PJ7gwm/pT2/hQealhIuc/Abeu3CpE6zudK
	 T+1JFaRf5rIMEjj99ymTzhU074HMkUoIHKsttV0x11pMkp6/KTwYI6GHv/OK43dMu+08I
	 h7VTgJ2X46jdKiPcOAVOVR83tjPD1LV44zbECoXMvZNyXjFe9iGuLWQnkMLDXE+I7MxbS
	 1fXDTxqQoxjGdc4h6yTATp+Ny9gXy+m5HjTEXGChRJCrgUQHq+XaD9IS8Uwu7Vl1DS+GY
	 6HZnjA5sCXp6pSbWkwVR7Hh8P8B3/CPjedprvczm4pkBB4OaRH5FmpbglO/1BmRUYDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oHKbjDMn;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A19606A33C
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A19606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oHKbjDMn
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so191156066b.3
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546849; x=1798151649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=oHKbjDMnY0fDYY5WXKA1PK/n3ARDDJeI6WPxdw1aIlLQwZeNcUYeFxI/bajFBL71Ok
         91CxMg+EJDDZX/OQfedUPl26aXlImxBoiE28yQwqgdDSSSg3Q1HFm/T/qd+FaqGIQ6al
         Y5m4ccWrsTrrKN1xV2sd4RGfWO2d4WirJYC7oqHIAWXLe+Pkw4V4lh8ctasQP1ok+Nyt
         aUTaAU9064Ao74PW+AADsFDcChEMlXqzMuHFMDypxWfk1C0pCeNqJH5oADi+F9g3DkQL
         io23ACLGqXxloWG0lpuFdNlwUxX21rWlndCr18AojIoUn8j341PvtYTHaWi6cZolHhMf
         pRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546849; x=1798151649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=GIGU2SJGZi4R3g1+7sC9QNVdscG1nUTAxziU+FnOIjJqZGu4n5cUX+IavM/0jimHRu
         lufOzIGxgLWxqeX8sub5xMjy4kMpl657yCVtbLEfsNn6Z6KVNFTQqKrSVEpXDGd6ZneM
         Kc4LRe82N5VaxQJ3EaBgMuLCy4ye4ulxdpLesHWttffcKUqwPVcU82YTXvq6fg94fBKW
         w5XA0tnN53WBx6uON9g4nbh/R+cwqcIRBalVlzxfYVeiEqAVtf1ijRnzdttxEryCYu+m
         NoVn7TbNCaPLdtcALCJZesvnECMJszf8u8lffkm5TVVndSXMmyCqxXg395Dimkpb1PqG
         lm5g==
X-Forwarded-Encrypted: i=1; AL+hErH3E6qkd0XWp+83tccfxCP0bDjalfKjSFjEvQt3tSGfL7Zy5MuwI1IiwRWHDCCcwpIoOZVGhdaghRkT4eMt15BIxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjCBNxJGy7QEDCW+m29hUqxnuf5tBXRB3bwcsx//igAQElBz++
	NQ++UhXX4DchigPGQv7heVOyjTa+NHBfEjPb+qO2a8XTYsfWVIBt1u5PJaB2b3R60b1+aJzd9WO
	ui0cFdPY=
X-Gm-Gg: AZFdTZfgmjgQ2+yiSnJzpvpkxFb4Xa4nBJb/hI1Z73q13ScHleq1zDnuEAbTIPytLMX
	+l2KjzJqSsPvzgsnsFrA51aP4SGVXFFztaRqkCW3cfJ8IAZ4fM2snZf8/kN2MQ3zQwqg0DRcTz6
	FzcUu8YiFkJyYCVxBV4Ku2iGQTbXzwYPNBfHuTzoaZEL6fgnqs9nfS+ULNJ2y4zK30JFdXl+3W3
	ddTTlb6qtMbtXxaeOFVVaphP5Ato2cF+QW6r6qTPg9YN0rawZvScv90JIbCpeM6k5n59kSo6lPC
	XHmiMI4B+9J7FHzdvKTmdWvEZgIPnkIdt6uYhdJMNf0LIBLti+4oCVJ8tXxBJZXLBvyXbY8dj7m
	BNW4lalgYZmWKfpvvX7TPWZsJBVSevx3lnFPPeUF1lvctyBbCtgEt8Uk/gx/e2GCFjlOu1+FWBw
	f5Do2En4IxI9t4f285ei+/3aNyqaMBHdrqd89nngiAdISoeIzftPylTTdGd8B7VwPqbngMuhVI+
	yx9uQo8uGgzVuv2sLtG40nMzg4e3RnLxheeNNdkf+KZVVyUG5FAOJJeKbpEO1bFSybLUzzjjggS
	++Y2JKuGNmIJsqIWY2y6M4E2bLMXXgTBSv6gDSVJ7YV+aUF6btnH2iBKM7zmZAdXjUTvftAP6HX
	pHBl1Up1WhLVSAnsaemBR7b7RU8ay/r51WN9CxrQ=
X-Received: by 2002:a17:906:4796:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56bf84189dmr12718866b.15.1797546849684;
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:05 +0000
Subject: [PATCH v2 04/18] mfd: sec: Add compatibles to s2mpg1x meter cells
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
Message-Id: <20261217-s2mpg1x-odpm-v2-4-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver cannot
find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.98.0.rc1.299.g237ac43ce3-goog

