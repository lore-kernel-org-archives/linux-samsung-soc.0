Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620195;
	b=PA7eIIXmgRl4efYJwQwuW5q5dq+JLocS6dIARcsqlvmh/bHhO+lXk3wsxcIdx3wXRQ5C
	 dq79IlYCe6DSTO+3HtQH0L1mFp4g3GwBeYtHWsXvZC3bIIqueG8IU6F6idc10Dwn55yQo
	 AX6O+ipgAdz8y3GOaZhLdP+CGv0GAGSzu9ETN0sw3oCCuU89/B86Nvi9EviN6OK3AGAm0
	 77pDaq1rKrDWthzzN5TDJltzsIsm9kghHU6l+OfO+eXPGykyYPvT5+BLtM5FQTh3onqza
	 i5EyryxhyUN5i2Q2pnmykX35AOCAroAqV4z+8n8skS6nphqdmQZvpOt9sNxovOxNH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=8t5kgQf7dGaNb/DuHbjm2K6iD/1P22WVZ+QLUobGjbw=;
	b=XcSuBW0C1HQt0VDYMJZA2FzAmhNDBwexvP/4tLJHrkKhqsSSUMGBtcGjiYZglrG2yAMr
	 USBYm+xrLeB43e8sPsElMJLDzgRQt0BegowK6MZqe4j8NCM7lCulYP6JtNLPmTvepHB3T
	 HOzpg2DNse38g1pZpiRT1FMaDRn5danGnm3bocZSs6dbuklFh4gDeuvDJRNTOlIENkLdu
	 aBddIs1OWxfqM6zEjos4b7Q0jZLpJ08w3RCmUALfILV1eAl9Bwocs5SuCSVGG94rU/v9Q
	 oKHW1oztitacLaPH8Yr2idx1K6tY7pEWd4oHM1eVx+RwiqcuQS+gEVLQSHhpqyztHkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz6DqlZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E0E606A31D;
	Mon,  7 Dec 2026 05:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz6DqlZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756281F00936;
	Mon,  7 Dec 2026 05:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620195;
	bh=8t5kgQf7dGaNb/DuHbjm2K6iD/1P22WVZ+QLUobGjbw=;
	h=From:To:Cc:Subject:Date;
	b=mz6DqlZ0BfOnjL15I7TQX1sJwA5J0hbBk1gxv+0NnyYGJbbHVzVg4V6LgXFz4zUEH
	 zWIj4WdslH99M6p3huOu+dP4Cxh9Zhyltc1ipihzf4BR6edyCldBK4/nrnU2DUNgOf
	 73VA0Jf63tobC9PeOb/vG/qf3q6LNqxZCyV3iUWzdqFvJ4eHWmUDxWgPpzdlfzdKCx
	 ZOVs41FwEgaMJ5gWMU1qlhCviCNFwcPoviDmda+uBSlcTE/wQv7tE+kL6+J1S4scm2
	 GzCttUcdyVNpCoe1bsCJ0cmEtqe1oYJSf+Zr3L9cMxx7HsYujvKj7R/fplpKh8HVrQ
	 di5kMIRULoIXA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	linux-clk@vger.kernel.org,
	Sylwester Nawrocki <snawrocki@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] clk: samsung: improvements for v7.5
Date: Mon,  7 Dec 2026 06:09:42 +0100
Message-ID: <20261207050942.576027-2-krzk@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2725; i=krzk@kernel.org; h=from:subject; bh=wH8w3EzVLnI88w7eKRWmvnv91brkSFMajRkiLht7qcY=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj+Wr9xnYPLWmiRu8Ox/7CWcnjcF8uFcPEe3a 43x/cQZsGWJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY/lgAKCRDBN2bmhouD 12SfD/4wHJ+Qama/HDgbeyLP0wc4DVWNpMSoaox/P2Or20nI0nD4/acr7hNocwUjpB2gO39xhe1 YrE4jghVOWMz8kjHW0eHsJQ9BCe6n9NDYO/ZJ/U4Palyxq16YL2g+EQ5k7Ih00+z3A9iyxny1+E 2s8DpsPN4qvN6VxPHwxnvbGu09zjJOffwv2akznqXhE5HWU4eu68bDc5VGK3VA3ffaJ8tghcmuZ rFq3X7q5RUwjyvR87HgG594hzlsvLuEUBg+gw9hne1yWVqK+k4keBFES/ULXad9ed5lgAjOnnGk 5QEBAblEHsDx7RtBi4P2AS2ZKIDytVlFf7EOc7lto+QWrJrXcBXIOOWcyG7xlS+k4RKflbKeU+Z WWrdFRwDbjnlCDkhj91LKRbo7GL2FgOKivBBeu4VCDlwz5kLHijxBORZCetWCkYFNltcHAAnDWz sWGgraABK+P5FeWthQyyIrdUlzcwFYbLPMs5CDhJagWgSGQQTlTvxa/o1jrnsh9Chyd0oir5SS9 zIFLATYjIP5ppYKfklcFJhtxqySpCRjl7WVtg+W4SWoj7TMNXIwhIGr0aJ8VEVBK/sbgKf+Fo1I eivt2szFCZuRE78uIVEEoueYVUIPBt60Gc6hP/xX80ekrObxTfvDDEXq/H9RMdM0Wq6CnRgytHE G+QEDOtfbdQ4JjQ==
X-Developer-Key: i=krzk@kernel.org; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-clk-7.5

for you to fetch changes up to eda1eb4ef988b0bf701c55a7699e868f60f80502:

  clk: samsung: fsd: Terminate PLL rate tables with sentinels (2026-12-01 05:57:43 +0100)

----------------------------------------------------------------
Samsung SoC clock drivers changes for v7.5

1. Several fixes for old issue of missing sentinel in PLL rate tables.
   These were present in almost every driver and went unnoticed for
   several years.  New drivers also copied the pattern.

2. Reduce boilerplate with subsys_platform_driver_probe().

----------------------------------------------------------------
Brian Masney (1):
      clk: samsung: exynos3250: convert to subsys_platform_driver_probe()

Lee Jones (13):
      clk: samsung: exynos5420: Terminate PLL rate tables with sentinels
      clk: samsung: exynos5-subcmu: Detach power domain on add failure
      clk: samsung: exynos-arm64: Do not store ERR_PTR in data->clk
      clk: samsung: artpec8: Terminate PLL rate table with sentinel
      clk: samsung: artpec9: Terminate PLL rate tables with sentinels
      clk: samsung: exynos5250: Terminate PLL rate table with sentinel
      clk: samsung: exynos5260: Terminate PLL rate tables with sentinels
      clk: samsung: exynos5410: Terminate PLL rate table with sentinel
      clk: samsung: exynos7885: Terminate PLL rate table with sentinel
      clk: samsung: exynos850: Terminate PLL rate table with sentinel
      clk: samsung: exynos8895: Terminate PLL rate tables with sentinels
      clk: samsung: exynosautov920: Terminate PLL rate table with sentinel
      clk: samsung: fsd: Terminate PLL rate tables with sentinels

 drivers/clk/samsung/clk-artpec8.c        |  1 +
 drivers/clk/samsung/clk-artpec9.c        |  3 +++
 drivers/clk/samsung/clk-exynos-arm64.c   | 26 +++++++++++++++++---------
 drivers/clk/samsung/clk-exynos3250.c     |  8 ++------
 drivers/clk/samsung/clk-exynos5-subcmu.c |  9 ++++++---
 drivers/clk/samsung/clk-exynos5250.c     |  1 +
 drivers/clk/samsung/clk-exynos5260.c     |  2 ++
 drivers/clk/samsung/clk-exynos5410.c     |  1 +
 drivers/clk/samsung/clk-exynos5420.c     |  4 ++++
 drivers/clk/samsung/clk-exynos7885.c     |  1 +
 drivers/clk/samsung/clk-exynos850.c      |  1 +
 drivers/clk/samsung/clk-exynos8895.c     |  5 +++++
 drivers/clk/samsung/clk-exynosautov920.c |  1 +
 drivers/clk/samsung/clk-fsd.c            |  6 ++++++
 14 files changed, 51 insertions(+), 18 deletions(-)
