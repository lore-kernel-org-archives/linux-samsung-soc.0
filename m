Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757840;
	b=OY4vSAwv6Cr1jE+DB03EB1jadw65PrhOqNTRM1t+mOak2o0iby2tlGJ3+C9NJPAbVRfM
	 b5ox+1DcjGQ520tIGYlxEsQ7OKwowRPu8t0okGZEY2nqBn+TCGPPqPwhBULgDUTPlf+CG
	 t2N5qjsgw9xi4wM1C0CBHr4XXUp5iccCsGIXQTSF+ezZmnYwMx6fXJC70L+b6PZEqi4YL
	 M+7wThuQJQcyvbDPYvkD32sfGCiMMnk3g0Su+WJCUG502Cxg+Sb9W+10xgYXOk7Yd5TL6
	 8NgF81DdGTfbQj1P8YlwqHPilhAJzJwgZv9IUAfpV9swC0gcV7cQIKyvbGP2d7xBOsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757840;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HH1BlvxueYhEU4jSqyfonHzoFSe0hePgxJS2/PzdXSA=;
	b=oXb0Io6MP/n9yR7K5+WhjQ9PRh0KqXVy3grxSiijF7TUn19sPkbmAnimh9qs7yadZeoM
	 JFab/3+ENRCpphaNUTv8NuO6npbhhkhgqxb3M4QqCTLvOl3ZnyErEzNXot5hFp1e7RpRu
	 WB2t/DBC6cbgla7Z1tfd/EZWhsYrHdtoOITmfc47xYLPIvRgMchfog9NXYeH9ijsbZkZz
	 wvtqWWZAgiCr/5t3VLnFvPkBNyi1vvBy09hqGb6tcr0961n8+2b15o4BB5aeHEfqErksn
	 nfUOzFeL8lrDp5cSPllHo5ohPAk/GBi3/CVP77oQWh1ocq3CzpQG/BCb8n8Ml1GiC3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjhzhyYF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E10606A325;
	Sun, 20 Dec 2026 09:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjhzhyYF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757840;
	b=tjj/XpIwXnq9ePqDWUsbxOeA/J3NWgxlBRrT7oFHQFSWLy/48CSER2a7390Xc8mTUAiG
	 VpoQdJKp9NcbKjjieYxW0XMc8AYTIVcgq5eXGskM8XBpgIji9Q3Np5IDx6qGTgeqSWzS1
	 kRISQ3SPigh9ct7YKQ+DVTHUJ57DHSRn9tI1SgeUYK97zfZRtk1owHJ+FDIkDnFotfP64
	 GoURrnQUrNOGTO6nWmBHabKhaeFexI8htte68XVMU/P0r27Svc8BX2fVJAp3PcznxBSfN
	 /6sIir/yvgzw3KIJ+76O0g+r/KKZBqbIwmA0bzEs66xCaU77CID1pU7qNenjEGzRpYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757840;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HH1BlvxueYhEU4jSqyfonHzoFSe0hePgxJS2/PzdXSA=;
	b=CORWlxZi4MuE30NwzAanDGLCpGP7f13LjlElEErNV2C1um38Z2RhLLKa3OH6XlPIgf8/
	 RJRHe2sO2Xs5QyiePM9w9AwZJLo4M6myrH3qfLDyXN7s53wJ4KmVtPXBuOi390V4GHSKv
	 pjFrb3GqSNm0qzPSWdBup2aFkaztIINh9H/KfjJlKHcdLg3j5ooFuPYdLycO4C+qdtixT
	 svlKqmog+aWDWtiPFiGscM+uYq6AecB26C7Yynpwa0dx5btG1hwQI3mUgMBD6x4Aa01y3
	 N/jIIVlXEGHgZDc1Jw97cxs3GETx66gdWP3bW9MV3BBiw8o/6G433+KaIdAHyxTAbsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFB411F000D9;
	Sun, 20 Dec 2026 09:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757840;
	bh=HH1BlvxueYhEU4jSqyfonHzoFSe0hePgxJS2/PzdXSA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UjhzhyYFvqx77OHxIHmPon/goteGAlLTSqdSmCsQtPzSX8+WhQpXD9fn05efDRESu
	 Ns0Hibt+ZeKHTEH31Dg69vltNzl2JywCVsCX3VUyzRLib3+0apx5RwOvJ0i4DLf78+
	 xPfQpibSzFs4ZWo+TfNzpidSJbvzT2snXI1YZAhzqkeQL78y2/G1eJkuvohQ+DKYP/
	 CC7EHmQeWfiRXGl3jhML1HNDSyNpeeG5Od95ZsnqW7MmNJ+6GgK/+aPktktwclA0jj
	 aXYpSbd2Ce5gGvHgTS2AM7fu5/Xxvk9ihxJeKwshuAWJ3T2l99WHVgx59AU4NL7Op+
	 RgeGxAwkJ7caA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EBC055C1D;
	Sun, 20 Dec 2026 09:10:39 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] regulator: Add Samsung S2MPB02 PMIC regulator support
Date: Sun, 20 Dec 2026 09:10:37 +0000
Message-Id: <20261220-regulator-s2mpb02-v1-0-5159300e96fa@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2ibDWCnhVwyLPqZYIw/bYkwI/
 24Vlyc599wNEsfACbpqg8ivkMI8FahPFdibngYWwRUGQmpqIhSRh/Wh8xxFonExSKJGyRZt3aD
 xUHZLZB/ev+a1Pzit5s42f0N/I/JzLWf50MDoxMLO4xhyV6ElYxUr5Vsty+vFNU6flUbZFvKsn
 JOGSUK/7x/iSGfEwQAAAA==
X-Change-ID: 20261220-regulator-s2mpb02-104ec0c160bf
To: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org, 
 broonie@kernel.org, conor+dt@kernel.org, andre.draszik@linaro.org
Cc: devicetree@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757837; l=1196;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=UBfKqE3oXIJDHrm9xUiA5gr24fkISFeXz2mVcaLB934=;
 b=R/bFM3H2ABa6/joNovkuQh5Bg7KXk3lFSIFnYrsewGRS75/c57ACfg098N15pk+Nd8PW9WeqU
 sLawXbd/Y9QCwfmzIruMWtZ2rZE+WAVezktkG4BvESN144TyBIAWxXc
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Describe the S2MPB02 buck and LDO supplies and preserve the boot
selection of externally controlled buck rails. BB1 and the other
functions of the companion PMIC are outside this series.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      regulator: dt-bindings: Describe Samsung S2MPB02 regulators
      regulator: Add support for Samsung S2MPB02

 .../bindings/regulator/samsung,s2mpb02.yaml        |  75 +++++++
 drivers/regulator/Kconfig                          |  11 +
 drivers/regulator/Makefile                         |   1 +
 drivers/regulator/s2mpb02-regulator.c              | 230 +++++++++++++++++++++
 4 files changed, 317 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-regulator-s2mpb02-104ec0c160bf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


