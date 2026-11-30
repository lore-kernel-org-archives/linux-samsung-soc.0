Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=qeWHuyq+dv9aRhIYOZyDIzfg/HuP1a8J1/U1lVwU48iztTOWbQkdq48iyfuYD+xoplaJ
	 yDgqc4Bc1DOojoEuHGf//PxBbPL2dTk1ECb+t8N0jUHwp7FXwoK/lBdjICE8ADGjSB0mM
	 eu3+zwjZnen5RrDDcF0ZLxerYs1440iyBaYANggfm9Ssb6oGf38GGkfelIysf+T1JQxwI
	 eh5sPg9CnbHeejeGLGK5RWCF1TOzwmqs5B8emz5sdTF5E4ZStHlRABRhNu5WXcnoroVsl
	 sruB7z72gWrC95h/xc3CMGUNvbcnirNMU9TEk2gwAxrJtlcNz0CKKOhmFEb5DMbhnGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eSPDGHYpFNwdmQ36Eq9PfVBtuUCaUFES9HKKrHdBePk=;
	b=PqYKHw4iWzCp/Gv+gGamRRX3yhD+4i2qahLqjk4ODKAOnFr34vxxErkDsoF9Pc1o0D6u
	 vPRt54a2pOkGLUb4pFnA97YVQxmqTfzLZxmbAjRS9q1Qy9EISHJ+MEJ0ZQ83o90NitykF
	 Wj6VuyOOlK6oyNLmGR5MwujVqIE2nbpOXgfyAAHbwWnLVnL+YhtBY6/kiKyx562AGSU+y
	 q2AG/4pLyuNc7On5L6bjaXFuorhnxP6DhgIcTjZZXWPMa6wk8iiN0B112pzXx/VjzzVIV
	 h/l5a+BlLsr1V8CzyLOJPIjWc17ZWLVsHnxrdvPL55ksBdYKC2JWU10yVZb6Rgiy78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihuj4GJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E17606A329;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihuj4GJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D1E1F0089B;
	Mon, 30 Nov 2026 02:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=eSPDGHYpFNwdmQ36Eq9PfVBtuUCaUFES9HKKrHdBePk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ihuj4GJfywn0n9Jg3+48tdxBPDuh6twY4gTc2HaAT/1yfuXfBb+t3jezMaO0AiDEw
	 KlwaoMQc6+BO0VLiouF+EgABmLODbU/c9CGRnfwKICfyOhtWIKT5o81Ygfj+B5MhIz
	 qcOIfPYvmOn83hNyfH9PqQJFo7PKJNb6lN0RCHdwMKmti2q0GzUpyoONOkvAH6dqdd
	 KJk1O7Dl/kFytXOudajsnaojCfgOKqqt646YM85N6HyM76GbhKt5d8/wrhhfiP/c+n
	 FQJ+3oJGaDtGxqhGRhGJpAHBVO0h1628BcUknFYSmm5ua6/c4A5ErIvJ2cJ/l7Bnmy
	 3c5yhiVrPyGCQ==
Date: Mon, 30 Nov 2026 03:11:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>, linux-clk@vger.kernel.org, 
	Stephen Boyd <sboyd@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org, 
	Chanwoo Choi <cw00.choi@samsung.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Peter Griffin <peter.griffin@linaro.org>
Subject: Re: [PATCH] clk: samsung: exynos-arm64: Propagate CMU resume clock
 errors
Message-ID: <20261130-little-succinct-herring-73c2dc@quoll>
References: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> When runtime PM resumes a suspended Exynos5433 audio CMU, enabling
> fout_aud_pll can return -ETIMEDOUT if the PLL fails to lock. The
> resume callback ignores the error and can restore registers without
> the required clock. It then reports success to runtime PM, allowing
> a later suspend to release a clock reference that resume never acquired.
> 
> Return the error from clk_prepare_enable() before enabling temporary
> parent clocks or restoring registers. The clock framework rolls back
> preparation if enable fails. On success, the callback keeps its clock
> reference until suspend.
> 
> Verification included static
> review of the clock and PM paths, ARM64 builds of the Exynos clock
> objects with and without CONFIG_PM_SLEEP, and the kernel patch style
> check. Runtime and hardware reproduction were not performed.
> 
> Fixes: 523d3de41f02 ("clk: samsung: exynos5433: Add support for runtime PM")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/samsung/clk-exynos-arm64.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof




