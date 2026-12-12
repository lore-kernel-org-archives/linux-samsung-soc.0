Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047547;
	b=vJUa6I0VTvrFZkehSqU7PHoGIdGrVWXtIrTl9IMm2S2xPE7fVxy/lNjOlZ2Ed9wtiDRt
	 /OAwOpIEWePKllOdockI6jGc3c+GARVNWRtCBnJRpcIx6ae4iIHrCfdogyg8gcbshJ/C6
	 NkBaeLyUqev+BCEYcDmlp/Y5HGLe+YgOjp8fM74qu7dw6/MKagRqRQCKTapFf0+SJBthn
	 zcEPGlFSQ0dBPN3m1+K2rXOxfZ3qdAxdpy7coVneifnv1hd8NndXWvZMWWjVVrePfzXjz
	 EtmwSmUH1R9y/LdemNeF1DEiRt0P7spDg/K6S1SfRYgffoAHka/Lfs5NS0rlCRbPuBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
	b=CvbDimWvUzyyxVm9FPutqeBPJsaCT7gqSBGjVUHV3kF0u6yyLSzKOc5Ofz5Ti74FDwgQ
	 N30GCIhFrFxz8ANRjhswSK60dO6MVmMqQirT4ShdvY6C7FkwLjL/M5v6sagnGXotVLiB/
	 9c1P+uvKMTtWr1iRLuyNQrc/QuJzTtvJNsOUOrZdQTo7r7GTNzsDg1Q+Qgp82tYGKkxsJ
	 irBWb1X92MCB7FxaKZe1baa7CzfLwmMzxwpX8/sHGEfTRXvwULAivQzxrfWMghn/4I0/K
	 TnnctRQMyLJKdJpTYFQKYNsw80Hku1vFxj8yIEecLGBLO2Mf34eBGk4/A2lOdslxhBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNp0N2Fw;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18331606A325
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18331606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNp0N2Fw
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so1926979c88.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047546; x=1797652346; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=TNp0N2FwjO/wmX18jb76W5nJmLuOhbfPwvOgmp3u0MJyeWpvSqVdwTEuwVVKyz8AnK
         YVz2d2Xxg3TXZMTTuxWZpcyQycdlI9e/WLl1VowAmiUn6zIb4MtskEw9totHG3jIaj2k
         s1UR1wsjzrGTx0UB6NPXHxB0TnZU3SUYl/m+DgRTgphiq1qcTIMSNExCQ1wTGiYGyKAo
         u/IoSo2xmufvuDo9NBs0FpjC2djyCqBXf5fPwNWlsybKyV3qxbyndvBd5t45b1a1cCZ+
         Rnw80KauL6BijNCBqHXML2bRK218rQn6/56I3KiH2C5zDIRS8f+8oBG2Clr4SWfLrsH9
         N49w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047546; x=1797652346;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=0KKC1cyfUHDkhVi0K+3tprJxHq0UFOIuRDu4qN+VAckRJg0nsHUYZopT4v0h2TYDHr
         CeMjMhHYhspVF+KR55ZFvCiK9XLRnKY5UT24gHVfI0uwisVSpSkKV8vLQMEK1TuX0snN
         BP7g6CBqdco7yj0MfwpLl/yLnnNYQnKq5gs3hZMzFstbzcLcPoT8D4Dx6nYmi9hovuJJ
         5lyBwGyWtq6OC+4ILJZSSA3lzXpVw8bKasJwLINzKfzZg0qI3uCJQc2neOUUvc9r/gN8
         jMwxKIKMIHhJ7HURAbR80gfdCrzJxSekJyOUDAv+c2SHsusFRYloQ2gZQt1EdcE8fTeu
         KUsA==
X-Forwarded-Encrypted: i=1; AL+hErE9FCwZln+iUZpBYnw+Te9WMGRvaXH8szIu87liKUBPsCQTeiAysoPNCSCtmnT+2r6BMDlVSEs5QGs6Dwa2yoMwUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIYllSdffjPb4b8wrN4wqFwg/Fgscx+uorb8Z1ddQldkdGkN3V
	MuicgdAk9y1dl7uVlJ11XqQzYosRQ8QcsxtGUGWNdoPgjY4+Kl3+kki4jFE8UZFZ
X-Gm-Gg: AZFdTZfg8NMbn1ET84qDzxnueYkEO7Jt63bFmlOuZJIV+tlL2TGhHC9QIDLF/2vxntu
	ZIi8fCOzfrpxDYIiPQkEWykq6d3ie4UMp35x4v6u/sgnh1mPRArllc9XWSHrkyc7yeXClEAWFEV
	bsaTHTun0XxsNv8/GihB5y5boqWwpWKWqhWw25B6QRftgC7cLOFvkigUSOMLL8fN2uodQgehhLg
	YF6y92WXczOvFvIB/NQzQBteWm/q9ewUuNTiW5H0ecELLRn4jQWh4PK0qq/bbRASDX44Xa+1I8b
	4Auep2mKrVdTaVbhiJsnBVcyz1gGo8dO+kRbSFk4+1bNBlEFvnvXu7+iqQmteQ5+7S5gjmzmGP1
	xWZnihqQGXVVra8hVN8sCjxi/VD/YycAeqtnV+JHAXMPaofqx62sss8S3AtCHZEFNH6msfskTw2
	U8QfcoGkgLh1w2DWcKfloNUGnJTreALoWa4QWYkFNkV7kRDzE9vBLZ5wpJYaNoV4F05mE0vu10y
	SWOrdFT0IHSRAOjN+fthoIlrhTOQ9kTAqlIVLI9QN6UeKQkuquq8FIsh1bW9DFgpKEbhmQuX94B
	A9GiyqRfb/dgNAE8cGK+60ntHlwXPw==
X-Received: by 2002:a05:7300:fd08:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389f63d5f1bmr919239eec.22.1797047546087;
        Fri, 11 Dec 2026 19:52:26 -0800 (PST)
Received: from [127.0.1.1] ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm2884752eec.16.2026.12.11.19.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:52:25 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Henrik Grimler <henrik@grimler.se>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700
 and 750 MHz
In-Reply-To: <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
References: <20261106054210.2893230-3-nirvanah@nirvanahyj.com>
 <gab995302678.0.1795335886363@nirvanahyj.com>
 <20261201094226.GA817@localhost>
 <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
 <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
Date: Sat, 12 Dec 2026 12:52:21 +0900
Message-ID: <179704754189.4044815.13552620731285194815@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On 05/12/2026 15:10, Krzysztof Kozlowski wrote:
> I have no clue and I also assume there were different bins, I think,
> which could explain missing some frequencies. This should be compared
> also with vendor kernel for Odroid XU3 and XU4. And with older designs
> as well, because this is Exynos5420 as well and vendor kernel clearly
> limits MPLL at 600 MHz (e.g. arch/arm/mach-exynos/clock-exynos5420.c
> from Galaxy SM T800 vendor dump)

Thanks, I compared them. None of the vendor kernels I checked has a
VPLL rate above 600 MHz:

  - ARTIK linux-artik 3.10:          VPLL max 600, GPU max 543
  - Hardkernel odroidxu3-3.10.y:     VPLL max 600, GPU max 600
  - Hardkernel odroidxu4-4.14.y,
    odroid-5.4.y, odroidxu4-6.1.y:   VPLL max 600, GPU max 600
  - SM-T800 3.4 (clock-exynos5420.c): VPLL max 600, GPU max 533

In the SM-T800 file the 600 MHz limit is on the VPLL table (the MPLL
table has only 532 MHz), and the G3D clock comes from VPLL. The
G3D ASV voltage tables there also stop at 533/543 MHz.

So there is no vendor or documentation basis for 650/700/750 MHz on
VPLL, only measurements from my board. I am withdrawing patch 2/4 and
will not send a v2. Thanks to you and Henrik for the review.

Best regards,
YJ
