Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661064;
	b=JXvRN2UHvUyPHUcja1ck3+0S8oCEP8sPfiI6xk0wm2v8BqDshh3/ZdfOA3mruwp21E37
	 mEFa57D13l7glW+WWcfBhjJ+pb9N7hd3oM7kubhHIaOCAIwHhrNWa68i1vN7iKYJX9ZPt
	 bs52wpJCFX9n56WKOsXsiAwrtItSQ4D7MUx8mDArg2/ZGbfUQDYTX/7/Pna8wcF2hu26j
	 P3zgZJw4aK+iRXUwBaGHxDNc6V/D59qrxbv3oRa1aX6SRCO80Ma44f974Q8aJ2q9ydqJc
	 +Xkmsh7DmklSaQQlnrSPVzYATdipqrK6MlcircAKBuk9fHxcLvFulym08EQsbJnTZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661064;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=6G2I3D4FNYrbJQHxbCnOIwdpWWwSRkOFRmSTDjY2o+A=;
	b=coXJnSwrmZpxrOAcR0VS3PpENt8/4OfSRw2nILv1hyqrv7vtk+ED6nPnSIrThP7Z7AJw
	 Jrz4RIYsCSGSEHKs5zZZ3d4TF6LnPasDrD/tiyUMRsauD0bvl9Q1bfHPPR4QXbhzm+AFQ
	 r447Y032jxERWcsjKPqnp5Oth31kcFsOqAzg5zO/1CaCxHp/OYaBtAEduRTvLDF92kvQ/
	 6rL3iiY23CNpn3OeOJoNcpdOulgglEKYl3NEyv26gUOGtHsK5SZ8vbCee9QxeifdKbyVp
	 ZMJeVreCHSYo/o2Dy1Yz4J1iR+l6UWcULrH8xLPD+oSMkgS0lB7uFEhYdGK4vK7hcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cxohkppt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FD2606A31D;
	Mon,  7 Dec 2026 16:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cxohkppt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E121F0093B;
	Mon,  7 Dec 2026 16:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661063;
	bh=6G2I3D4FNYrbJQHxbCnOIwdpWWwSRkOFRmSTDjY2o+A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cxohkppty/+7+gwsxsmREFSBDt0XzHo6YFCO4qxbwKpUvo4yJ2F/zW3vdtWRn3F6G
	 7phBc9O7j4TJB3SUtA2/OvSuqUDG68J5POlhP3RJUZwYyMXxIZuuChfkcn3Twcb0kD
	 2RO9OIIovTJ+e6yp8nDjTRC7cmQ/dcqa44Pr2JZd2kMjEJ9CLhrs7harkLQiRgb5Ag
	 ohujweRPpGiEl6n7OV8GrDfB8UF/sJhE/pb9Njn1Fw6nBnHLavgYL+Dvw/xSbuFyVb
	 5W3Mvribx1kAwxi5QqWBm/F2HJkMTri7nT2wbOhliOP3ZJsyTpGlI2k5ciKKZFSKQg
	 EXkFH1Kc6aHSA==
Date: Mon, 7 Dec 2026 11:31:01 -0500
From: Brian Masney <masneyb@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chanwoo Choi <cw00.choi@samsung.com>, linux-clk@vger.kernel.org,
	Sylwester Nawrocki <snawrocki@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] clk: samsung: improvements for v7.5
Message-ID: <axbfRcZbylapnPYo@x1g10>
References: <20261207050942.576027-2-krzk@kernel.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207050942.576027-2-krzk@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Mon, Dec 07, 2026 at 06:09:42AM +0100, Krzysztof Kozlowski wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git tags/samsung-clk-7.5
> 
> for you to fetch changes up to eda1eb4ef988b0bf701c55a7699e868f60f80502:
> 
>   clk: samsung: fsd: Terminate PLL rate tables with sentinels (2026-12-01 05:57:43 +0100)
> 
> ----------------------------------------------------------------
> Samsung SoC clock drivers changes for v7.5
> 
> 1. Several fixes for old issue of missing sentinel in PLL rate tables.
>    These were present in almost every driver and went unnoticed for
>    several years.  New drivers also copied the pattern.
> 
> 2. Reduce boilerplate with subsys_platform_driver_probe().
> 
> ----------------------------------------------------------------
> Brian Masney (1):
>       clk: samsung: exynos3250: convert to subsys_platform_driver_probe()
> 
> Lee Jones (13):
>       clk: samsung: exynos5420: Terminate PLL rate tables with sentinels
>       clk: samsung: exynos5-subcmu: Detach power domain on add failure
>       clk: samsung: exynos-arm64: Do not store ERR_PTR in data->clk
>       clk: samsung: artpec8: Terminate PLL rate table with sentinel
>       clk: samsung: artpec9: Terminate PLL rate tables with sentinels
>       clk: samsung: exynos5250: Terminate PLL rate table with sentinel
>       clk: samsung: exynos5260: Terminate PLL rate tables with sentinels
>       clk: samsung: exynos5410: Terminate PLL rate table with sentinel
>       clk: samsung: exynos7885: Terminate PLL rate table with sentinel
>       clk: samsung: exynos850: Terminate PLL rate table with sentinel
>       clk: samsung: exynos8895: Terminate PLL rate tables with sentinels
>       clk: samsung: exynosautov920: Terminate PLL rate table with sentinel
>       clk: samsung: fsd: Terminate PLL rate tables with sentinels
> 
>  drivers/clk/samsung/clk-artpec8.c        |  1 +
>  drivers/clk/samsung/clk-artpec9.c        |  3 +++
>  drivers/clk/samsung/clk-exynos-arm64.c   | 26 +++++++++++++++++---------
>  drivers/clk/samsung/clk-exynos3250.c     |  8 ++------
>  drivers/clk/samsung/clk-exynos5-subcmu.c |  9 ++++++---
>  drivers/clk/samsung/clk-exynos5250.c     |  1 +
>  drivers/clk/samsung/clk-exynos5260.c     |  2 ++
>  drivers/clk/samsung/clk-exynos5410.c     |  1 +
>  drivers/clk/samsung/clk-exynos5420.c     |  4 ++++
>  drivers/clk/samsung/clk-exynos7885.c     |  1 +
>  drivers/clk/samsung/clk-exynos850.c      |  1 +
>  drivers/clk/samsung/clk-exynos8895.c     |  5 +++++
>  drivers/clk/samsung/clk-exynosautov920.c |  1 +
>  drivers/clk/samsung/clk-fsd.c            |  6 ++++++
>  14 files changed, 51 insertions(+), 18 deletions(-)

Pulled into clk-next

Brian
