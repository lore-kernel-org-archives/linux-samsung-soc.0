Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757519;
	b=ybbqTKguFeWs/hg3BHcQR2uFYk9HO2oLaAuE1oM3XCdJMpRn9zH+a8ZH/1tAcdPEIj8x
	 BiXMxSSyrin/YxDITKxZo4dhCipuMIoQFRmESXbtsZE548HJOpJoXpJKJ3O3xVwSNSmy2
	 qzOOIe4S8EN9gLYw8eeZ9w+h9JA4HicyypxBgnAXkXyRieLO/g1BsylHeuGFQv+iwwtF3
	 RkPy4lVcdM5sMDgov4sGrz+bMFpvHRJ8IMGv0DN4voK51g0FmoJV9I6BqbNgiMQIJSd0D
	 IIlmsMYFCnkcr7SzDTXLo5aHfJJT7E02BgtJoJnC/a8Om6ZFT94CVdRtBeH0FchegnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757519;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i/+0RLnkFNvOdTONHrPIfGuLvmHDQP3t5/Y0gbHJFyc=;
	b=JodPk9ISGvuRpA7a8y4iVFnZXdgaxma2zZHTsIOZODpvjDeV7Ap8FKW2brnFQ+3XN1ZP
	 pGPvKbQB/fL5ghiBiUC2iyDIsX6Qyqz2+zHRYkIzfcXu70KQXCmdFb89Nv+o9FfvEG+Vp
	 9CoaYrKKzF+r2K1f4MP5Czrkl06tHWMa4deAp+Zs1W3kCMH85H+A3VH/IUd+AKG8KHvQI
	 IVYtpPGSE4fJEF6AB9ybKRVsHjwsrw9w+0oI0o6R0VjaL1nIueM3Iw4rY4rV4CcOJa13r
	 hOVGW3SqQ2szhPVsWplrC4CNalyh6t71NQWuAMs/V2nfFVUjngoj1Ory3VYxUO6t/kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq8KxIGr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC85606A339;
	Sun, 20 Dec 2026 09:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq8KxIGr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757519;
	b=XNMddDMnaM2nApcX1iaV+X4wpSoRyQeUT3dmQN1uN5q/3CPCf1Hl80+HKjccna/mlbDA
	 MlXVvllJ8QE5OD1u6cSXvicmchoWGYSg52/lYeBb0HD1Y5OlEbEGBuOXSC3+AJ16yLwXH
	 A6ggg6sh0ZmQ1qswl5KbMw2rrdn90er4Uu/XrIK9feXkZ6HM5nImKZG+evYFRwExYrkew
	 Mf9FIbzcWBjLiUFm/4vWWLg7JIHj3fAWcIhIUuT6Rq0evOzDta4Bb2oF8X63DGMIZQ0R+
	 1FycAU0vY4hV1aFD5m6sn1Joe08RF3srZCB62sqU2uqo7CxDKXBUk5H2kK6vFpxDkZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757519;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i/+0RLnkFNvOdTONHrPIfGuLvmHDQP3t5/Y0gbHJFyc=;
	b=gyng8+1E7IErqUu5OJWtXr3rLjVL1mDcwK9wc/gu89iHvURRINhfIYEkPev6mxpPlmUE
	 V1mRJRGQvpWYYW8Q6ArjzmpAFDU7BvpNMFvnkekQn/sxDxbNZWwnJIojjyx9byNioITgL
	 YNum8jsZOaRzJwtpnmEkS0p2yOSqZUifWPDGzNMvefZd3RJ58k+JoNZQMu4HeAFh8ch2x
	 cJrfOAWrPn6MSKVeJI8ABjgVkHDNmDi3Q+nZNNCGRssepltYBuM45VZxoEOFWzJ8zH4QI
	 iXgGsUcRSBmbq2iOMfAzBQ5j1B1w5T9wkCX4Dx300ENKx/6z416kcpNvlcJaUoeuC7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D5ED1F000DB;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757519;
	bh=i/+0RLnkFNvOdTONHrPIfGuLvmHDQP3t5/Y0gbHJFyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Lq8KxIGrJpuv2Om7Rel03m4CjUxHJKZZt/Rwrd7BOxAwSZzLRuKA7H5cCgu3a7QR8
	 cFMMHcxh02Lm2h7oF8GHlabGD8SAKfLpi9FZPheDLlThVbwZ3wNGcloiuzxMnBV25d
	 J0nc8OUs7NwCmuwSoEgExaReeDVINnPoNTtONfX/H9HT4onfwf8tI5a5jc0LzWCL+X
	 R0OLbFTEnJEWlz3cdSygJAqTFuN4EZEQutzQgSCvp76fwXh+jgDJ/5MHV36dIOz+bi
	 dTOJkwc2yxamkof3Rf66dvJFsZiZsfMqeAuqA8g4f3qPD0KDceco8kq1QdOHnYh7ez
	 orUu4X0Km4APg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A4DF55BF7;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:18 +0000
Subject: [PATCH 2/3] dt-bindings: clock: exynos7: Add MCT, AUD UART and
 SRAM clock IDs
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
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v1-2-a3b2fd8d6c1c@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 jbrunet+clk@baylibre.com, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
 robh@kernel.org, peter.griffin@linaro.org, conor+dt@kernel.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757516; l=1109;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=XWQ4icKm3O5g0U2shQOwkVxr/HQtkCLoLngD0tiiqXE=;
 b=gBmmJvo3lK7gnxArHNt6pyyb/OVpHNh752xBOg/Ee9nFKHdXt2C1+JXpCUG102D4Kv/HZPxrd
 HT+IfdipmsSDpZ/0UCwbugoi/qpvnjNqpD5zlDmKygRR8qpkP0GFLBL
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Append identifiers for the PERIS MCT gate, the AUD UART bus and serial
clocks and the audio SRAM controller. LPASS needs the SRAM clock
alongside the existing audio DMA clock for reset. Keep all previously
published IDs unchanged.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..4ebc899 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -125,7 +125,8 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
-#define PERIS_NR_CLK			6
+#define PCLK_MCT			6
+#define PERIS_NR_CLK			7
 
 /* FSYS0 */
 #define ACLK_MMC2			1
@@ -200,5 +201,8 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
-#define AUD_NR_CLK			6
+#define PCLK_UART			6
+#define SCLK_UART			7
+#define ACLK_SRAMC			8
+#define AUD_NR_CLK			9
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.56.1


