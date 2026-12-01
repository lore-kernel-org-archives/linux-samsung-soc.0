Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796088766;
	b=AQYyqela2mzqXitbOLAx8InQD4NBCNNecVgc/XhwC3LLXhC0cvNg6musjbjf4LcY9WkH
	 gBJgedUu2PYNckYSgP8N2Sshs2TgxIw1bBVvYKDo7KdPBWJy9WqeP87zexSKF1OaKS5ZI
	 2LZCh7aC5Iy8pLDF9XGgj4HXswaSxh6AcjvYXhBktrZAS+qOGLkuZQk0iYcIi/nnYPti1
	 aHa53EKFsugazeuIKePqLBlmeUrBBahny7/WIw4YK+57Ozey5kWSRDiSVTZeWfEXx1QtM
	 3Yi7zNV/NNw5wliiwO3E1S6cJwLkyj/O27iWoYBy/KDQpCPEKkS1J8gy1PyWZVS9Mew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088766;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Asz0Jgs/NNDa77BQtoRb4h3BkCxq/5XyblYbYwZePkg=;
	b=jPfOl4wVbVMbVqN13UBr58DlUFXJUryp22PvfEyol7pOkvGk4NBVIDlqWEiRnmlQESp/
	 VN9suGVnYKLySoLtXHiD5vtC0FzY6/hcxgaaEjt0augkWJ7hVj+k54boNCHefVICYPsn4
	 4R5zHr2bmqnzPPd4JdRm5N/A376mNFCSKitzd/uW4C0zD3Ir2ZBC1ShXUSoch/p1rnYrG
	 HBTXvupJrgIVJukUXQmVL1rQlXB4gy1eqnFacAuWvtMuB+LcVU3XO15DehUKHn6ew9cRE
	 KaWC6tHStGBjRYNHqqCWNCcykVrJWc9I6ZZ4DfDQXeSio0iUzfgFH4poLfnrR/27Iug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ysj25MAK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920EB606A31A;
	Tue,  1 Dec 2026 01:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ysj25MAK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796088766;
	b=LULPmq89uHEUilLOeXq8X6j3zTf/eyJg61qcoE4n6TS+lIjlspF/0ebIw9BzaE66H5UD
	 AmJBu6+d6EporLzswwYZxAc18r7ob5J+aQut6X2jTCgp8ngYQfzgT4YEghoAa4ERzG4gw
	 fnkV5UW1Ljoa93tQHOW9u/IWZsG1OhVvXnWbDhF+Dbc5G0JvuBrimgI3o/VCb3ZjB5k2H
	 ILJ+Cs0ikxDtPYZYgpq6puLBkwRtk7pTRZyJfEa2rsW22liuDMFT+kd6vFnxdGELqwTyR
	 a9rYi7VR4v3mL6QKitCRADNLJXjVRhDGBidKSBsAkwuC7NacZQAZ3AXVH18sFmA1NRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796088766;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Asz0Jgs/NNDa77BQtoRb4h3BkCxq/5XyblYbYwZePkg=;
	b=Z3BRw43kLQoQI5zbmrQpPkgGy3ZJ/fm3YolFklcNuqHg3GdNRbHEr0lfs1ou7JPlmD/t
	 p4l+9PUwG+KHJej90JkAjY5m9Xw8I6ulDmxcNerQcXnKh1+nXmUiySff13EiAEgaS7xGz
	 nasVf8OaoBwTiG4kzNbgpoNk1dV05xkE2NuwrebXYG781olQ9afKdGnuXRFTZdKPT6B64
	 F/rzKKSdD4BizwI1OaICAejbomsBndIYdJC0j1eS+jNdLOLfORtWhKiOBF6ZqSxVt7iqf
	 6FtEF40yKHUNu90NYHICDb+295ZJuiXPBMIujRRWobOxkOpQbNAq1D7Sj2SE0SaBSBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A76E71F00897;
	Tue,  1 Dec 2026 01:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088766;
	bh=Asz0Jgs/NNDa77BQtoRb4h3BkCxq/5XyblYbYwZePkg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ysj25MAKq8XA3OoFDlZyP63kevuNUU2ZpWVOUA/b3J41ku02OCuRkLSC3GDIszgSO
	 hheXPjwpmdUSjqzo44kGPyCGnETUX1jHwLngc6bB1KKQ3sViv5I+cbs8lxJG/H2sGn
	 SetfjnaROUgLS1RyOQcqpBEBt176kMAdDXqUSgnP7vJCa26hxxMWGmglOXSABkh0NF
	 wSCfJXyFYkcOvRV/Ny0d/Hxpd71UpoGrEIF+hGbxVRsvmUhIcC2aaHaGCepIWtKt56
	 ar3rGxO28EtDe5xdkiMkHpW22PSsp0kXsO5yAiPnnGfwC7adgRmQXsM+w2JCey+RCA
	 7880Y2LDMWFxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06E264EB3D;
	Tue,  1 Dec 2026 01:32:45 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Tue, 01 Dec 2026 10:32:28 +0900
Subject: [PATCH] ARM: dts: exynos: Increase minimal ACLK400_DISP1 frequency
 on Odroid XU3/XU4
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
Message-Id: <20261201-odroid-aclk400-disp1-v1-1-bb2e79570996@docomonet.jp>
X-B4-Tracking: v=1; b=H4sIAKsjDmsC/yXMwQ6CMAyA4VchPdtkXYiAr2I8zLVo0TCyqiEhv
 DsTjt/h/xcwySoGl2qBLD81TWMBnSqIzzA+BJWLwTt/Ju8IE+ekjCG+X7VzyGoTYd02Dbcd9SF
 6KOmUpdd5315vh+17HyR+/i9Y1w0leJh6eAAAAA==
X-Change-ID: 20261201-odroid-aclk400-disp1-4877d891fac2
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796088764; l=2677;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=ygWOzhM6DezHQArYbEN9wXaaC8geZZ2g0J3XCGzyhi0=;
 b=9bnrB8C23OI8vl7XHX0xYXSDLACipxV8mLZiiF6K7WapU/hhZB1QtZN++D/4TbWc/bR4xSfGX
 bfT0umjGrdYClQNQJif9Mu+3ljMecwEcv8ExrfeRL5Q6k89QhLbxUeY
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp
Content-Transfer-Encoding: 7bit

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

ACLK400_DISP1 feeds internal buses of the display subsystem, including
the Mixer. When it is set to 120MHz, the Mixer cannot handle two XRGB
planes at FullHD 60Hz: DMA underruns make it read past the configured
buffer, which causes an IOMMU page fault and a kernel panic:

  exynos-sysmmu 14650000.sysmmu: 14450000.mixer: [READ] PAGE FAULT occurred at 0x22fe9000
  Kernel panic - not syncing: Unrecoverable System MMU Fault!

devfreq lowers the bus to 120MHz because the Mixer traffic is not
visible in the PPMU events.

The same change was proposed for exynos5420.dtsi in 2019, and Krzysztof
agreed to this workaround if a TODO comment explains it, but it was not
resent. The bus OPP tables are now in exynos5422-odroid-core.dtsi, so
use 150MHz, derived from the 600MHz DPLL, as the lowest OPP of bus_disp1
there and add the TODO comment. This affects all boards using that file
(XU3, XU3 Lite, XU4 and HC1).

Tested on an ODROID-XU4 (Exynos5422) with Kodi on a 7.3.4 kernel
(LibreELEC), showing the GUI and a video as two FullHD XRGB planes.
At 120MHz the page fault happened within a minute (within 10 seconds
with bus_disp1 fixed to 120MHz). At 150MHz it did not happen in about
10 minutes.

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Link: https://lore.kernel.org/all/20190319132601.3589-1-m.szyprowski@samsung.com/
Suggested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 arch/arm/boot/dts/samsung/exynos5422-odroid-core.dtsi | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos5422-odroid-core.dtsi b/arch/arm/boot/dts/samsung/exynos5422-odroid-core.dtsi
index 2f5b8602e020..a74d07ac264c 100644
--- a/arch/arm/boot/dts/samsung/exynos5422-odroid-core.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos5422-odroid-core.dtsi
@@ -248,9 +248,15 @@ opp01 {
 	bus_disp1_opp_table: opp-table-14 {
 		compatible = "operating-points-v2";
 
-		/* derived from 600MHz DPLL */
+		/*
+		 * derived from 600MHz DPLL
+		 * TODO: below 150MHz the Mixer cannot handle two XRGB FullHD
+		 * planes at 60Hz, because devfreq does not see the Mixer
+		 * traffic. Remove this once the Mixer requests its bandwidth
+		 * via the interconnect framework.
+		 */
 		opp00 {
-			opp-hz = /bits/ 64 <120000000>;
+			opp-hz = /bits/ 64 <150000000>;
 		};
 		opp01 {
 			opp-hz = /bits/ 64 <200000000>;

---
base-commit: e8ea0df3106d95bc48a14a275e49946510351cba
change-id: 20261201-odroid-aclk400-disp1-4877d891fac2

Best regards,
--  
Shigeaki Asai <y-asai.0816@docomonet.jp>


