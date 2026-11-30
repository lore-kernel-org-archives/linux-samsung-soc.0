Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028351;
	b=Fx16zoT9ew5OowCNlYpPbx29t0Lu+VwZk0caoz6X3oLmSqCmBN0yAZHhLHoNCl9kNqwh
	 EsNxW0Y78WCsp8wdoPvc8ocDAuhmAU4WyFRkbT9C35uGTrcjAHcYve3aQ6kCq3+uxEESL
	 trdFfFU6aizQ3dVY+eeTH3CuQYqY0jh9UfgZgVtqYT0iLfLfDjogdDB1GmFkAWEu1lw+L
	 qTmsX5Uq4KHMTqSYzEJSDbhoRh11tMojgS+oTlbz2W9He1aNz2oMZyqwg4S0tfW30U+v9
	 ZIQlcGBjPWDB3reLhJOAeI0HlU6NgwMnZY1Aixl408HgpMlBVh6XnsO0KLuLY1kdLtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=;
	b=IGi59uvHP6MnZbqAkWMf1QWAGbZfiwJbNCS503/4kBLYnSXIvLfHR6Hkl5g2Td5TGz3t
	 85jc3spm8EYgI+zP3IntbEFwjHgo2gJgoEGeNfTjx6H4Um5tzkghEiSETUSn/vEBdFg09
	 AsDrDrkmxVGITuqyIFfBxvgB9UrVTtFtqleWZhEGRa5f8FNEmEhwUUzdlYqEW1hmu0WkX
	 o3xQKDwzsPmiueMjAefu2gDJjUbvB0PcalJuca/9WUKfioQbY+w1/hSRua0zRZxm+ZegF
	 7oUNtbcLIMz2uwAHmMEoflk5yxAhk27I2TVTsVfGukUzVUTf14wVS7QenGfpDucyOYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n6OIJZjM;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F41606A33D
	for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 08:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F41606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n6OIJZjM
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1ae58d17cd9so11670725c88.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 00:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028348; x=1796633148; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=;
        b=n6OIJZjMaTZMOJYsCFezK65kg1n7pySRFJ+aRhLUBZsH+ualSRX+Uzmg7yznLIbZU3
         78G9heGJSi+u7ukD8JICt/7+BBKRKblhf1M0uisAUC8w01eqkU/WT6xa7ci9GU5+2imz
         9WqI/LAssaKXH8hZ0fjzghTninRv5OixqfJYP2/BAqqUDvwvq3l+AqB+z6KnjmT5EbsS
         +quVnh2UluIlT1Xh5G09AphoxPz2N5bQrWinqjwnWnMhZJx6eND6gAMbTJa0xS5vlZxu
         vxk980rom9BKoQh1bElk62VDwcYE9U0Wqzi5O6BlBvCg23E1zgJLpv2fRM8Jqg89UpTf
         NBzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028348; x=1796633148;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=;
        b=V6k/++Tcb+aqM3jkltSiojzoTLg/9yCXp5En0/x62HerH3rn2cBqSLRHIPIOPOptfc
         H6VC7RU+VkaqOOeZ5aI6W0OMRtizIuGZnkSk+9YbO2Qs21o0E152X6nBmuyr9iNxKLS+
         0WWcLJJO4Jd4JTnOgas3YAFQcKJKz4C/Y9ZgwtVV+EArSRk1WPDpo3hJYAYW9AnsiYB+
         6uvm/ToRKg6d180EiLFwMFVAdu39g7ehnQN46OQn5CiQfJl8O1txuS54Xow9v8wwcO6n
         RmTJdYT6HGfUheQICe82nSCCKBcN1pwW4boQwW5UcFfmp8WvWgU/U51l0jvdZFYW/QNJ
         MiVw==
X-Forwarded-Encrypted: i=1; AL+hErEh7UbXkKqlwpDaxd7wekUYwHEuyr/GfbQO4/yb1ARP9A5FSRJNIaek+kdnMcd1XuMm0gOZT2R9VpZ9rQ778ghs0Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z81/L/wk5IAQHC8rAF9hYVwtS9wkWKbXB6mZeUI3S14zyCM/Ko6
	rR3pf9UqL7eiCuY2qZ06CFmxpXpYJbyR8Ew9G06nLrkhmMbjlqwDBsV38b65h6lA3k8=
X-Gm-Gg: AZFdTZeCGSljOIeBSH16SiOHkb16vweVTI+dGqCH+X8DTmArbo3PxfkaxhXPeBTqY6s
	Y8VXV2Rom6R6wA7e7MzERucPf6dQI5CApYjXFyBhp/g5zXFunuRY49onfWguJ6Blrr0NUWwlGrA
	80/OR4Xxa0/VLzP98Y+jxoz0Uivfn2+4qBiCJeNbjqfTtCd4v87kMrMANUXHz+FVa/3bOZbuyge
	qpZl17utXl738TxQ+AG2sx9Jkvad00vJ+UR46Ut2OAFw93k204A1WuMTjXGMX+3aHEJkekYU+6F
	OSsgnckD7FXzYGTLmjQtUHzARkQGCcR44e+SGTR2u/KjrSwBDOE4gZ/AUP7YxMezldFlj3Mek/K
	aqiHuSGgcoa4EIt262i6YC3FJeFkanYarGG4FMgQV8jdrEjBH4dmIMIf2/Th45lvfpQutMc1Fmh
	CwHL2MKsDWMxrNiS5USSwNRPQ9/HsTW0fBWmR590ehCwKyHFgVhsiJOs90wW5NnCf1rngFICgzT
	7kcaG0Ig7+bLD/zXJok+kY0qQ8GOMK8YYEs9FWxL12F6oBj3zVj4s6kUXo00TVVqYlrcoGOgReO
	mDVSJdhAjnu/CyinI/nYLDlmBuCDPkAs8LtzMsBgQbuV4vC/lSI=
X-Received: by 2002:a05:7022:e0d:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b55668c573mr45849449c88.0.1796028348216;
        Mon, 30 Nov 2026 00:45:48 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm76438703c88.8.2026.11.30.00.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:45:47 -0800 (PST)
Date: Mon, 30 Nov 2026 14:15:44 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafael@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
	t.figa@samsung.com, kgene.kim@samsung.com, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH 2/2] cpufreq: spear: Add a platform remove callback
Message-ID: <aw03uJir02JoRYty@vireshk-B250M-D3H>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
 <20261127113322.390337-3-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261127113322.390337-3-202300460064@mail.sdu.edu.cn>

On 27-11-26, 19:33, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The SPEAr platform device registers a cpufreq driver and retains the CPU
> clock and frequency table. Unbinding it leaves the driver and those
> resources registered.
> 
> Unregister the cpufreq driver before dropping the clock reference and
> freeing the table.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 2449d33a4055 ("cpufreq: SPEAr: Instantiate as platform_driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/cpufreq/spear-cpufreq.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/cpufreq/spear-cpufreq.c b/drivers/cpufreq/spear-cpufreq.c
> index ffe5eda82f0b..91aeaa099f8f 100644
> --- a/drivers/cpufreq/spear-cpufreq.c
> +++ b/drivers/cpufreq/spear-cpufreq.c
> @@ -229,11 +229,19 @@ static int spear_cpufreq_probe(struct platform_device *pdev)
>  	return ret;
>  }
>  
> +static void spear_cpufreq_remove(struct platform_device *pdev)
> +{
> +	cpufreq_unregister_driver(&spear_cpufreq_driver);
> +	clk_put(spear_cpufreq.clk);
> +	kfree(spear_cpufreq.freq_tbl);
> +}

This also can't be built as a module.. (like pinctrl).

-- 
viresh
