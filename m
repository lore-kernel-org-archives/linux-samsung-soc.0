Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989461;
	b=2XYDJEzW57Cs0k41ChOwdij3jq6rgSO6fPKOPN+6fvDPr9A7bSQMMlg6wSPzSKoKvXg2
	 fYLIhGs4EGy4yk6jsRz4vKh6bJWWZFBxWEH8MH+KpV4SMOj5WVwnST0WdYtFAkU0C1bIO
	 LuGLB6EUI4tEVTv46XCuvZRQuOoCYXEIq+rtL9IA6eaIaOe77W03jASqMb69e1DU76c6K
	 DjHsc1NbiBSbg++ulF7nttfHfUTok4BSE05IEAvmDUIED/mBQXMHdAcFR5FUFaEEzPqWG
	 uMVzPYpMaeCx7iUnpBOV4sg/1lfq57WUQwnFx/srR4fJuR0kVkfZuIzNTFaJuqZSnjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=;
	b=aw/qsmKfZ7vvFCqwDErsCeypjabXyw+8+TbghsuMKdRZ1nZ7ViFxgs++Zd6le+PRcKmU
	 bpNaDDbEqYsz4gSfmQ8MvWh32bXhsldPEPAV7qLSroTLtwgbGJTtZkesZAY4a4vB/yvCr
	 0YSFH3bIKU2Uh5YwdcfwRS9oSUz60gH0A/FOE7pWrqwCG2yAi22VXNzJee8T6sjigP6S8
	 kZvjLy2D22hUE/bg2I9nZYQyaIhdeV8KQ1a2Mg2VwgayfxaXkKqbs/LDkZ0UC85eA+RdG
	 FyklUEFSEAmMwZXgDW8R2vcA9Ukc6/gnin6SLDrh0kFF5hWTdRyJgCKtLKXebPvoVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KjWlpe2N;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCF4606A31D
	for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 11:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KjWlpe2N
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so8147995e9.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 03:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796989459; x=1797594259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=;
        b=KjWlpe2N5+ww7rlWYFWHZJtAiTqgWL7l2YmhOlMyrS1KKlKq9xs0NK1ufX7LPukVjG
         EeJvG5sGV7+Rg8LOKIlDCziOrPEj7HlC4M0RFgwUelsxzuOYtWvXiUgFeTCwkRM4Euj8
         m5+qO80ot5zr+55j8MnlDH+iHz3fjyE0Lp+YO7KPCj5Lj0RuKXa+WLVX/x4tE10KcABi
         M0Ng/t0CAp9f2EC3YQu0H0mDegeMUwlMizV2IXELgX0FhDzuh+VHz3Ea000gacS+L/IF
         AUdDFx0GBCILdqFOI24ZShicsWYPTfk4qtSPSKmO7V2iunupjIQ3NZFvq4QyOm3K9zi7
         w23Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989459; x=1797594259;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=;
        b=s9uoUNPS88lcDZUVrsikTl/b48njUYPS8773hCzgaQ5Fe6c36RuYJkCEoMkIhI8O55
         YErgnpG23UrJrbGWCgBxN64LJDRDQaxtJOk6YzMP/NjrFyv+ubtkzkuLpFjljEPEocFR
         KlBf6cKgU7wD1JD1LIkp02Nhjuoo5m5PzqKp8m2bHV+txq51erlPij3/wSGdti1L3wlz
         AU9MSBcWLOh1e8Om8R7h6pn2UmpxZgRSxhKYLEKNhV/+BHYjFRmG6aUdffAgcJXd15To
         x0YfeU2tV3DNEhYDBOhzLnCM4qcZqO9iYQn3wcll9cbzhtAYXqfGiwCCDH+8GQRh3Fhr
         5hXA==
X-Forwarded-Encrypted: i=1; AL+hErEDV7Vk6AaztOORl56qW0VM+jmC9CZujovGgC436c7Vh3IFcv2D/cZU9hddzem5uU3TASN51lN9jAAnG2DEM7okzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+6tAUCfF2suIveVRjoSGWSTRjq33fSXlAwx1y2A0RuEEnLtKfp
	PQFOjxpaWAbGv2BTjrqkRXzyje9fi9Eq7dGUMOSs7noYD91T30Bs7f6i3YIoKhFkbFg=
X-Gm-Gg: AZFdTZfHDW1l/fZ2wjeEld09IfIrPKNaYHOjdHNeiELHGxgaTLEWEXQTkXWETOUojeS
	EbaWF52usIupPsVWjgPaTwt8aa4RAja2jkeDZcKJnvUGNUIAW5MwUd+Irqi+j74cQOMQeiv0Fh6
	2sZWxOxPNqZU8WSgtLfpj+StOks8lWgIV1313w6AAGYzc3v7xzSf52ErlmqxJSop9XBHECA4oTz
	vn+72UATkmIhQ4IO4pcslnddL4mB39ne0Hn/s2MV8m2GDxoRNZaquqgKOP9LaG8/xU4JobIC7k1
	6qKE6e5Uh0YH8Jc9Ml6lt8f4PYLAcc36Vpw1XrTLEkupaFk8w32dYyF8uFzyaV7wE0sOKnA3N2C
	JudtCq7d4AuXk4qitAPbemKyWJVNBGv/AvJaoS29aK4fE1W4nopZQ8e8AsKhz8RUVeHCzMGdVfL
	iL70bAZKa9OS9VXStLPBoL/wNnxVz3XB7n3wfhlTFLJRbUJIbDZq1ornHsAGK5sUyg1OH4VCsTW
	7D2QOvd2Q4gkbHjuPGe7vow1/qbgBTgrs8KhGSGQ52HA0eDfPoUqj8rc1UJkwOfFuHkV9/sNcYc
	KtJw8vkSxPBDrWhoZVB44tktmg0ZT3OCFKJmvHg=
X-Received: by 2002:a05:600c:c0c9:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bc27a20122mr36262265e9.12.1796989458794;
        Fri, 11 Dec 2026 03:44:18 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm41071955e9.1.2026.12.11.03.44.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:44:18 -0800 (PST)
Message-ID: <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
Date: Fri, 11 Dec 2026 13:44:16 +0200
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox
 Array
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, Conor Dooley
 <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Thanks for addressing all the v3 comments!

On 12/11/26 4:56 AM, Douglas Anderson wrote:

cut

> +  Conventions will be supported with a small number of properties specified
> +  for each mailbox.

Nit: a short mapping from the conventions to the properties would help
DT writers, e.g.:
  1 (RX):            google,rx-payload-words = <N>
  2 (TX):            no property
  3 (half-duplex):   google,rx-payload-words = <N>
  4 (queued RX):     google,rx-queue-payload-words = <N>
  5 (queued TX):     google,tx-queue-payload-words = <N>


cut

> +    properties:
> +      reg:
> +        items:
> +          - items:
> +              - multipleOf: 0x1000
> +                description:
> +                  0x1000-byte aligned offset of this mailbox's client register
> +                  window within the region mapped by `ranges`, matching the
> +                  mailbox's index in the array.
> +              - description:
> +                  Size of this mailbox's client register window.

Nit: since the windows are 0x1000 apart, "maximum: 0x1000" here would
catch an oversized window in the schema rather than at probe time.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
