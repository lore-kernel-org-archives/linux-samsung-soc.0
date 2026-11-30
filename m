Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011984;
	b=P7BUOK3smpKoVi86YGbBhdNVOVH48uWcbifLvrKgNqCjIw3NJ+/Jdg9W9KHZbjmVwxha
	 J75ikFOU6U/JY3GTo6u82/1KI/0b8cusU8RK4ig4Lojiu3uDLU9VMpa5itv4+EPcOgARo
	 XnQ6y8f7qnMb+S3xzgODrveZ/COFNtN9FuzKJbtgXquEZ+D8MomYAbO2ls1GilIetz0Hy
	 /t/SbIwrkhGWBCIqfAQW7OznAGAlajXkjgkfrA24Cn+Vo/Kzj36x9D4zN9MipOwUlyHt4
	 /nOHAJdVwk7rqEdL38kSVgA9Z4TDIgbuijDmCGWCgUSNuU6swneUtGcBszFyCtWd5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
	b=PvZtyD+Th8unps0zth8WwcYbeY/kRWblb7ebE9qnnsqNSSxDg9Dm//Y2Qbbk6ZoY57QE
	 2G/ydTJ+ao67QVeA6F5auJ5hYqlc+h9UvhSFR/g4do4D+WV2RdyqSmFwBRz1Nmziwfpkx
	 PQ3H0/B5VKUlHIBuvt1OfUyEy3JDiMjCzw+Rpcwf4KUHsF4YyoUlQxA4pH7zL1sDXBDg4
	 EqxkxE0l/qUQq1Fxl8quOzJ2KUErqFIDxoSAkMLUnyE9uhNp/AsJGEhjOk91PS25fOL46
	 49cd5ZJxOI23ni17BKk9NHaETbdWJInhtXo6TuNzudBH7z6wDz5dM+w4WN+SIQS3qYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sWCHI7Y;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4E0606A329
	for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 04:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4E0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sWCHI7Y
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1661818c88.1
        for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 20:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011984; x=1796616784; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=0sWCHI7YEm1wRD3jfX3vL09EW6BBMkgVsgeWxSacKTVWuDzuzODsp4SdKQKeGsFZFP
         Utm/cueS5eyQDs4GN0UWE+R4vTS9ThtrQoRLaAlAdZtpBetWkUr6HeLDP7vAj9uxebJi
         W/fhZpBjcP0fKZ31vpCX3bCQIA0UuzxF9342M6shH2lfabVyzLIvx4VryqiuB4hyVUva
         GS0scC8QcNAXZjQexQK3dkLwQWASPhnwzz4GmW5t8Y2+q7UERPbN776rNZ/iBpsUb/tP
         5TRxv1baC6wv0/ls+xfUjs1UgGUDPg3uie4a7hmGLROuh17hygtpvvRuzJVMmLOSrGfm
         7xFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011984; x=1796616784;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=OHdgN4Ais6R+YZLcPiTiT8a5itQqeE1RVYP9b1X9l473khEmnoEzBfX5YfgQyv7LQp
         dG9R5/I6d26t5eCXEtpDzx89nYqN7QA1a0c5u2vnJUAiZtI3GqeBIUbEN92vYLsY2X/2
         Vj5NrfJWAAK5t46Gti+JAFl3PcdE7eAvc6cKyVI4aJaMxE9vKFPTcYiD1J7nce3Ymb1I
         kcJtA1Ac+leYfjuC7S8G29mq+2ZL9SDsclmcctnhRtfIOWw+tjOvY/kkk8MnVk/zXqpn
         +5QatMpv0OqdTEID9DabN3XtL1x1Xqu3Nd8KDmSmlfWjtSdKZuDzgqapl3bHfj0z2034
         l1uw==
X-Forwarded-Encrypted: i=1; AL+hErFau4zDAooG+bZ3XOHNodKL9cu+1z92Hj7o4BuSsZtbgTy9GEQ1091WNDcR+hKEgqhoaZxnz8eoiw2gkODZW7W8Bw==@vger.kernel.org
X-Gm-Message-State: APuU4Z81CjpNGE4LOds9RnYtD00gFfsPivjKnVG5yDYhFsQ+ok3H1gdO
	5OTaYTyWn6ZoLiDqzO8zApyd2DH3T7lirDqneft9O/9hiDA/6CPwrJW9
X-Gm-Gg: AZFdTZcUwYLQzwEf6bSY0YIfE6HiYb6GsCc7bhgRPLrjXExkBbsdJEzpWAYmSafXwyb
	jrNsJVDAonB/+net372d1HqDNMruUCmUUEwZAvi3t3DDwgTV4XCBoviOAisES9qG26MgllenKRd
	/t1nLJahuLhZe0GMNHjapd6zQo8ZQ99feWym5dnZWXtigLNMniSsu7v54egnyth4J4zmUYZ3UH2
	Nzqsw9XxE3jEcjgtkf/hO1vyNnHGQaH4h6QGqhpcOREpUPQn6A4hrQBRMF2F9U1TPgqJR35NnBp
	ogbA3QdqxT3+NJiydDN8FyLgwAFKMUHBgg+2GBKP63pGOu5i6EaZqa5FgM+QYbOxy41txqUBxUO
	7NH+qgfaQ6AEBxI1W5AV50renHsr0SK3In0T11fPgw6X78rHzZ64in3K3YK/G2qbQqQw0Mk6Ow4
	wWhZ9Jti6IIEoLnJuJnXkUXqgyIMblzH8XUXeR7OjWKKlN5I0ipvnTKJKpPARrVed0AltX+3nYJ
	7IAqy90mTAHlEgJ4Dmzfo3HLherMUlOJtmA48tkmf4YZtYSGale1kVRHD/lHXVmran+dNlIS4JN
	mKVSLXj0S1dVf6ui0FqRs2m/OD8npNc0Ygu8bwl0CD5yCE/EwN7yprRNzINle052ULuKBA==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id a92af1059eb24-1b556898c1bmr32085936c88.15.1796011983660;
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm72090659c88.15.2026.11.29.20.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Date: Sun, 29 Nov 2026 20:12:59 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
Message-ID: <awz3XATT4k0l4T0Z@google.com>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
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
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>

Hi Lukas,

On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
>  struct s6sy761_data {
> -	struct i2c_client *client;
> +	struct device *dev;
> +	const struct s6sy761_bus_ops *bus_ops;

Would the driver benefit from using regmap instead of
hand-rolled transport accessors?

Thanks.

-- 
Dmitry
