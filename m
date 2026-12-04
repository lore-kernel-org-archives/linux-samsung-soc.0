Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404803;
	b=Iff04f09PkZqBTbY/IHqUHhdwnR1ATI1YO2CSbvEqDwiDFAOEdFoD+es4oTWwf/Jcaqn
	 s52tRFulR+CEK38OdxNTykYz+IWGEBRpue2cadzWF9r5IgfnKL2TByMjVkrEjGItdsd3J
	 pifbelEGg06CYN9KTGg60AYkywoPIB1CV4NDzw2+SduOjfn1P7q6EJ4YibH5H75WRAKv+
	 LoNoGCBGoyG9q4SRuUQWkn/hRki1yuv9oTESocTWnrSvEFwd8mOqY2cHP8vaVDgWOsEiG
	 D7Kc9yM82unAvZk4OsFlcTksqigecyriO/1jH5JFfY7J5dF4KFE1a+sInXhO2E7XYAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
	b=3a0eykRXuFwGD/MF7QE4aP16py6t4nFZh6NTXcJp3gG9wJU8NaBOAzvBVu5D77lW9ZDB
	 3gQQv1cOM7YjUZxbof26a7sCXVeFeIuT3EiC8bNvQB/ZMnUcr7jUnwxVqjBEMDJ3Of5sd
	 ClN5zkN8U17JiVFUTH81B0z7sx1pMOSwH9EuwekBLaONg8K0j/IlATbpL67/4Hgx+hJme
	 YOPoNuLLigpo5e50SEyBYFQ9/kU1nvwPXvZwJidZ5fGrT/WYE4rqQqy5cWlhCFdbGgnP5
	 aTboR1845hqrkYHKUCQ4OE5Xsz2PJvsr/5Lp3M/fgzmk5r5z9uqW4E4vcLTjDoQjFAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PcFHP9CW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD15606A33A
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 17:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD15606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PcFHP9CW
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so1271033a12.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 09:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404802; cv=none;
        d=google.com; s=arc-20260327;
        b=H54eKXAK9EJ/96c9dg8udPKAP6E7KS0HD8Eoip/CG0mDJ28kkVP4txcQXVZhUmBxu7
         +Ma3qAH9u6tNDpQ6HsE/FnwI8MsJcUGDmaTM3kotMVjYzsComj5xLb3u991aUhyGIdHx
         gu4OmIVTohpb7Tq05GPzpE5D2Slfdq6sPdXT3obvm9oB1v2+CmHl6EISmiUjv7zhJuOK
         NZSKcJmO/l7ZevDO2T6N8AEzROd7YEkUtar1/Oq0fw1zzY4m76w1tC0TKY94SwFPEkOH
         OR/1xFCAUVWtElZ9D+odbh5aJZMqXKOi3A19BCQJY9F0K5QxUksWGNGDM6KOTFakLQ2l
         NcaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        fh=3VHLZuIzi10c95mVKAV64w3HQRddVghk875d72TEDik=;
        b=aUBXYtg9yWJA7UR553FwXATCHEjdFb7fpthwW0HrOgkKY+4BRwGUvP74GSyRqHeRN2
         5+dOpx6gGmD0U00z7bniiZe9b6op435GAz3vSNU2fPC67RPaXqTzxv+riMNhIcgDQkx6
         0ygrAq67Q8hVsTzflLOBb9N+GtxbMb/flw6qGfBSkRfR6Gv0I1KJ9jFT4bQHeK3IykUD
         XeX3Sc9wztn3QHJziv65u365E72xPLYkANpOql0GHOgI0vQt7VARJzKzJVaacOjDmucU
         LwfNBZVnxpSvnHmmTj684FCVEzLQHhNCwBl5jItgjunbQviQeIlU+/XYdqVEEaP6GidY
         LJ0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796404802; x=1797009602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=PcFHP9CWj2NP1iKplgqqmg6tdWOuhxKkvccsQZPVt2flZld7n5DWcViqYpyVx67r6i
         QxDqZqhhj8AKJfh5T3K1z88nCHAEJkW37wkZJXrDof9X2jXfIQJZIo8XvxJ/gOSeSDcv
         ZssTFaxURjJf9IHXkBdAvEQd/wqCfazufCv7ynwOI6kwOQCK5Ds4/LJrRtn7dl2YGP8M
         RzEkjVxh0snsA4IZZGGusN98hePbmo0qDnB/ZnuOm5Zn4A2UfvojXtKva+P6eqfnDbQl
         wj1E9nkl59NWdGiYoKC2NYp2i8ge9W84CSv1p6uYHzV/tg1lo7IpwQa07P7775GjlEv8
         lVMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404802; x=1797009602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=LbTUqxB0pUM4eqwGVkid6mnuixWqjYu3xFrRG6A1S/7n4BHXo3OL2BzhfuR24JgsYs
         GyBmjijvP+YMCRJV3lP3ADM+MnIP1pxG7kmzXTgB4la16wFq8Gv8j1Gskq+9TNeOjINm
         s6wJLvKQMFP3g5TM1iDavOBZd1MM02+W5rKD0Pl09VXKT8WF0EnOXG4qpR+GYe+Y3tai
         jzXk+Sx68Sr7wAUxshBCO0h4NB818+x7CS8fqm+DgugYFNo/rQZkGIGxX/sXhhDxJqL1
         Z2AJs/pK0Y/KveNf58CDHieIKxmT2WZKdOp9EvMO4YIUFfcLmfS9bu9psv2tqViLXfZe
         K1uw==
X-Forwarded-Encrypted: i=1; AL+hErEF7JsY/h/s5b0rEIQvPD9e8PatjU9gwVNmz4sCzBgaqKZ7DzPYZD4hmBCeoy6kz3K0mGcK0BebYqs8UF0eS9l1ww==@vger.kernel.org
X-Gm-Message-State: APuU4Z9pFkweyQvCllDUo77ZbuP104wlVWc+VAnVkBzMm75l8XTp+ctg
	RU/HUrsoP+KDCasBK0YgOmmsM52D7Mtpm4yYNERlAxGaIGXRJRDhHeFoanQAQc7JU18tlFaBh6N
	2gpfHipcps9TF03T66z8Wfr+n77XtJd1cOws8KEV1Pw==
X-Gm-Gg: AZFdTZeygqrc4f8o79zjUl9vehXQiotLVF7e9uKNPdXuX9rw/Q9H2qlCwWI7fGz0K7k
	4zn1jUWdq3r/U9t+e5i8ewgnHEt5GwPjVBJgdTfnp6bdtDVa5SzCJEB5FDAgVZOkEw8SzKHuo8E
	y5RqTnsMLrj3YfJZjuLK9IMGjAGH1q0upWAvNOHoE+Tw/oP0zznGkgPQr5y0aP47RO3qoY6K4zW
	+cdSqIbHAY7KY5YhlgpF7DzIjhJUotokpuW0TyhjTbYPBe6gg50FAZ2N0oY0I2XC60NdoSDTvL2
	pb5aee+5P4ecGbw8ztJV0jS+ZHUfmT6yL0UOGBxdoLCnO+Eje3hEU8hFdDSCGDiZrsCjD1vtIeY
	JbBOD2+RVHrYDQ4J91Rjl9PLMed4KdKTIV2n/Pe2Ha3eHMJBXT5O2J5JRFGgUFhijIomncYQ+
X-Received: by 2002:a05:6402:5d2:b0:6bb:db98:d963 with SMTP id
 4fb4d7f45d1cf-6bcc135670emr1763122a12.7.1796404801861; Fri, 04 Dec 2026
 09:20:01 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145336epcas5p15df887955fa75c8fa2d41fc0790703e2@epcas5p1.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-10-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-10-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 17:19:49 +0000
X-Gm-Features: Aa3M54qIf3opMFUC4rRDRHP3-Ml8ORH5OAmPCN9xbzyzS2Cg7yE2FM6VlA-Qf4I
Message-ID: <CADrjBPpt+LngE_8VKbHHeGuDi9wQB7tBBfVc7bbUHos=j8fh1w@mail.gmail.com>
Subject: Re: [PATCH v4 09/14] clk: samsung: exynos8855: add block hsi clock support
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Raghav,

On Thu, 3 Dec 2026 at 15:12, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> Register compatible and cmu_info data to support clocks.
> CMU_HSI, this provides clocks for HSI
>
> Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---
[..]

> +static const struct samsung_gate_clock hsi_gate_clks[] __initconst = {
> +       GATE(CLK_GOUT_HSI_CMU_HSI_PCLK, "gout_hsi_cmu_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_CMU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

This patch doesn't seem to follow consistent name mangling. The above
gate looks consistent with gs101,  in that "ipclkport" was dropped
from CLK_GOUT_HSI_CMU_HSI_PCLK and gout_hsi_cmu_hsi_pclk.

> +       GATE(CLK_GOUT_HSI_SYSREG_HSI_PCLK, "gout_hsi_sysreg_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SYSREG_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI, "gout_ufs_embd_aclk_hsi",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_d_tzpc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

However, "ipclkport" is present here and in many of the other gates.
Can you please make the name mangling consistent throughout the
driver?

I prefer following gs101 and drop ipclkport part (leaving it only for
the register offset macro).

Thanks,

Peter.

> +       GATE(CLK_GOUT_HSI_ECU_HSI_IPCLKPORT_PCLK, "gout_hsi_ecu_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_ECU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            "gout_hsi_gpio_hsi_ufs_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_aclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_pmmu0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2PC_HSI_IPCLKPORT_PCLK, "gout_hsi_s2pc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2PC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_SPC_HSI_IPCLKPORT_PCLK, "gout_hsi_spc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            "gout_hsi_ufs_embd_ipclkport_i_fmp_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI, "gout_ufs_embd_unipro_hsi",
> +            "mout_clkcmu_hsi_ufs_embd_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_CLK_UNIPRO,
> +            21, 0, 0),
> +};
> +
> +static const struct samsung_cmu_info hsi_cmu_info __initconst = {
> +       .mux_clks               = hsi_mux_clks,
> +       .nr_mux_clks            = ARRAY_SIZE(hsi_mux_clks),
> +       .gate_clks              = hsi_gate_clks,
> +       .nr_gate_clks           = ARRAY_SIZE(hsi_gate_clks),
> +       .nr_clk_ids             = CLKS_NR_HSI,
> +       .clk_regs               = hsi_clk_regs,
> +       .nr_clk_regs            = ARRAY_SIZE(hsi_clk_regs),
> +       .sysreg_clk_regs        = dcrg_memclk_sysreg,
> +       .nr_sysreg_clk_regs     = ARRAY_SIZE(dcrg_memclk_sysreg),
> +       .clk_name               = "bus",
> +       .auto_clock_gate        = true,
> +       .gate_dbg_offset        = EXYNOS8855_HSI_GATE_DBG_OFFSET,
> +       .option_offset          = CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL,
> +       .drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
> +       .memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
> +};
> +
>  static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>  {
>         const struct samsung_cmu_info *info;
> @@ -2344,6 +2516,9 @@ static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>
>  static const struct of_device_id exynos8855_cmu_of_match[] = {
>         {
> +               .compatible = "samsung,exynos8855-cmu-hsi",
> +               .data = &hsi_cmu_info,
> +       }, {
>                 .compatible = "samsung,exynos8855-cmu-peric",
>                 .data = &peric_cmu_info
>         }, {
> --
> 2.34.1
>
