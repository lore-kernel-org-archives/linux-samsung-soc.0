Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859644;
	b=VrkLtlZ6pPwb4D+mik2p8mi+dCWebqmW6nJL3ExDRmTcvnbw1QVPdaWZFHWxqtECJ0cw
	 +8U3q5OYlaPCgC0ia9QaYURuChbu+Kw9/VTPHt0LL4q1gcL+gVXuMAlhY3L2j48C5KuvI
	 kToEE1OmDBpOz9REY9V+gskS6TAHhRwd0+GbK1coMJ/EBw5IP1A/FacY1NDhSsZQdUquI
	 gPPB/sJE+v008WV9NO8kuGNeheTv1YFrwUqNyEmKd54aFkZKmG4Powqcu2gX5WzKSCw6v
	 TjQcD+HLGQYA3OrtqrZouCBSKhcLW3QVTtDBS+AXmPyAWBt9sZb6S/SGgm1Yk+6XZXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859644;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RQtNwX94/u/JzypHEjaT7xDmqxxBGRjADu8dVxugDBE=;
	b=EfPym3LmH5mRSFDJhmLcpYNo14cqYGqLelZmA4WhV/gMeuxBDMc6CDRD04Atsr5/4nUy
	 /CmXcwHI/oUlKNUzbynTxVKXZlGiKNqlflg6l7OwOmpzvQ73EWwmlUAjOzvTe+7pWlJP+
	 +tTPufRkbv4QhuerhPNnKweyydHR4B6n0qnCxgLF4O5l7e9sYGkTtCDL7byIa0fLSJX8D
	 /VeJv5/Mu1k0cXOz01cxdGl3Jw2dlod0bHG2lHJS8GzaLeCMTG2t5dWJo6+g7JpBshWN+
	 rhcpXMP7HQzEkoEoC5bU4oHlqUT70Jcx9ZJyGsu6sSQ+rd/WeEVVyNcJqjeOKVF6/PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cGMv/9d8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5E2606A68D;
	Mon, 21 Dec 2026 13:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGMv/9d8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859644;
	b=gu18fo2bQuEAq54egLw/JjIDigzLa/mOmZ6BK1cnTOw1ErP4Q0w1PQ7Iy82ckYH9ibll
	 0IfXVVjcel1GggCuc0nKpIwcvsBYQYKujigvxzLbRs4qGfvhB1J8JAH//j0n1saqqIweD
	 3ouBCWPiqWGkl0cY4hz+xRWeATa5hElwSC8Pm73rvPYlAXFDkpuQVsOUCsYTSzx2K7/l2
	 VH/ruwh6IH/v0+Qyi+4lzzd0XdB9Xt+NrdaYkIY3OscVaJezWGsiIuNWQGF6+O5xaQyox
	 HtIFxTEjNuvwFbvbL6PM1nq3TRLdkoLdNJ5+uHrPFPaxF4eRWGfPVqxKj3V6syZD6pQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859644;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RQtNwX94/u/JzypHEjaT7xDmqxxBGRjADu8dVxugDBE=;
	b=Rail9w7HQoacfkFR8S3OX1zjGwRJjfa5pU1gGRFtZvHd5Es+wiE5m5+oHq8kruFB8Z4p
	 Zsu+Sdc7dlj3bK/VYabfVz7IVnhwwl9T+JaMgm7ihG05QTTrOgHDN3L0+0me0WnGTy3rd
	 iy3wEjKpecjesNQxJ3CQ/L8sfIlo+Ypf3sJec/8VliePPZOOe7J6gbTpUjT6OJQ8TUwS2
	 hI9wzy0joTR+GlqVwgUvgctch5p4O2M5DQqHgV4C6sHXyBB38/A0E28DGitgdNUNq+l6g
	 gZfAd8CBzTWQKUSifuMyYXP8EeBTHikc24oYiR/NyesUsAwXqqZcN5rzaeqwCCWhK5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3430F1F000DE;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859644;
	bh=RQtNwX94/u/JzypHEjaT7xDmqxxBGRjADu8dVxugDBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cGMv/9d81QtlVLX46b+5BcAcz1508UTux5NsTHXZbXDDF5YX8pI4KDCb/DaBFIQbu
	 k+Rz2ObW71QU2RxhJ/7kD7qsD8w5DMvuzuQV0M0eEVXRGiw5kv6wEjkvCkXjmrMG7L
	 fULYTqQ8530VprI7GVYdG5SRqkcBD39eunHiIEaP4k5eQ+fLkuZCaeRt2Nrhxy3hVy
	 CMAx0K+F+atu6IDaHElXg709sRudqBRtJG258EFfK2je2uZov95chXu4WSHexfSiRB
	 GhrTpGS3uutq5Sn1vU4h5Opp34/5Bsmh/Rt9nqUUfy25Smj1L6eg2yIavuIaDHD5Qt
	 1cbBY96SBwRWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4C2B5627A;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:22 +0000
Subject: [PATCH v4 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART and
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
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v4-3-9de60e4c7917@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
To: bmasney+clk@redhat.com, s.nawrocki@samsung.com, 
 jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org, 
 sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org, 
 peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859639; l=942;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=2XA5utZ8fMkn+8YoKzO0hbGL4eJY0pIurpG8RybUQK8=;
 b=SFtv6qz3u+tswTjwPF6v21T0WR7EbYAk/ajsPVTgWQC7D6j3toBM9uifRb/y0or/sOwkxWKEt
 qQYNRM7AWXKCQRObs7Eddhi10BvoS/XryJqbPAJFCI9ecAZ/CpPWo21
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
alongside the existing audio DMA clock for reset.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fd13247..9be7716 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -119,6 +119,7 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
+#define PCLK_MCT			6
 
 /* FSYS0 */
 #define ACLK_MMC2			1
@@ -190,5 +191,8 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
+#define PCLK_UART			6
+#define SCLK_UART			7
+#define ACLK_SRAMC			8
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.56.1


