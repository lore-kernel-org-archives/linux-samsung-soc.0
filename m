Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391656;
	b=x/bEOexcOgoAOv/tovLi7yTNRPD43eYXeSmcwGi1X+T0BcrIRSUEn/B23NZ7CvaCGm39
	 waykAHMpN/1Qnn52QqIXUqlhXV+R+BpHGgzxKW5lsIb9vLUrctA3hPIPM2Y+OdfHMYp0l
	 NmiMduY8RXq+BmW3/qjE3MpOikXpSOM8tiZywY2Kf8AYato38QuspL1NIjb3TRfg9fC1w
	 X9yZYO8/iYSWZPXkWjvIzUYPKBY2u5eF4LrnSwnqhJ9tAARfqfzo51bJyz0LzYJM+d4X7
	 cVuiigzL+6Gcrj78NJmeL6y16i6HSZ8Y71AjYyhherZVmig5GyJoW+YM6y4w49hC4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391656;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GTDCFNY4+qIqwZZEKQFetUYQNkj+yr+wZUBxMsdssdc=;
	b=OyeA//PDGExphpxCdhR45Db8vwuBv4RH/fx3FFQEgrMV1MlphiGKqrPudCOjzaTTqeC8
	 kKhUEvw2TSbGW07IxU2B4TyBwfjDEvnO7z6GMTpfbOQndU4NL6W+InGkUNKd8pE3NbXEu
	 rRqKUbr4RsyZrLP42HIG9l0WjLeKiK/MUEfOp+rgH4aNnpTS8A0w1IGwhIBY0DyTmVuLz
	 QJxltk5Tkbfkjn4kovY+ANjhJqFogxfrd4yJLS9CoaLnOifIGIRrNc8LgbhDQaLi8JN/X
	 ytmlfON5HL04F6B0sn9YQho8e0vredZT972NmBGQYWbHac2MJkeLkOvBa8ml4TEbqAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grimler.se;
	spf=pass smtp.mailfrom=grimler.se;
	dkim=pass header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=B3BjJSIm;
	arc=none smtp.remote-ip=91.218.175.187
Received: from out-187.mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46491606A31F
	for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 17:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46491606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=grimler.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grimler.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=B3BjJSIm
X-Envelope-To: linux-samsung-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=orq6DyHTOj3o3Z94Q8pNj431m2s/KRHqlrbCYhOLTEo=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798391652; v=1; x=1798996452;
 b=B3BjJSImpjJtcgMDKnfoc3sVFt95r0Ac25EDEvlAyvTX/G5Lw6yB0a2F+Q3oe1P4MN3WfguG
 MMUCCJNfXFtcK6qf1pGmAJfC5lYouyPFa/Rf1gPfGMDrtkhzhMNp6MuIQkzIU2bCFuDiYhT8jyH
 R8XztCJK2wkfDoylBKDErIO0=
X-Envelope-To: linux-samsung-soc@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id fe4c0ffab71d8ac8;
	Sun, 27 Dec 2026 17:14:11 +0000
X-Mizu-Trace-ID: fe4c0ffab71d8ac8
X-Migadu-Flow: FLOW_OUT
Date: Sun, 27 Dec 2026 18:14:09 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Mohammed Benachir <hacenbm144@gmail.com>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, krzk@kernel.org,
	peter.griffin@linaro.org, alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
Message-ID: <20261227171409.GA133626@l14.localdomain>
References: <20261227123318.615-1-hacenbm144@gmail.com>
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
In-Reply-To: <20261227123318.615-1-hacenbm144@gmail.com>

Hi Mohammed,

On Sun, Dec 27, 2026 at 12:33:17PM +0000, Mohammed Benachir wrote:
> The Bluetooth controller of the Broadcom BCM4389 in the Samsung Galaxy
> S22 Ultra (Exynos 2200) runs its UART at 4 Mbaud. The driver limits the
> rate to 3 Mbaud since commit ec18f48bbc41 ("tty: serial: samsung:
> Increase maximum baudrate"), so a request for 4 Mbaud is not honoured.
> The controller has already switched to the new rate at that point, and
> the download of its firmware stalls.
> 
> Raise the limit to 4 Mbaud.

Does the vendor kernel for S22 change the max baud rate in the same
way as done in this patch?

> The UART is clocked at 200 MHz on this SoC,
> for which the driver already computes an exact divisor (UBRDIV 2,
> UFRACVAL 2). The value is only an upper limit, ports that use lower
> rates are not affected.
> 
> The limit was found and this patch and its text were prepared with the help
> of an AI coding assistant (Claude). The test below was done on the phone.

The above paragraph belongs below the ---.

> Signed-off-by: Mohammed Benachir <hacenbm144@gmail.com>
> ---
> Tested on a Galaxy S22 Ultra: the function from v6.17 with this change sets
> the port to 4000000 baud (UBRDIV 2, UFRACVAL 2), the firmware download of
> about 780 kB completes and Bluetooth starts. Built and tested on v6.17 only;
> v7.4 has the same code here. Not tested on other SoCs.

Please test on 7.4 as well, you might very well discover some other
regression when doing so.

Best regards,
Henrik Grimler

> A 4 Mbaud limit was proposed in 2012 and not applied:
> https://lists.infradead.org/pipermail/linux-arm-kernel/2012-February/083151.html
> 
>  drivers/tty/serial/samsung_tty.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
> index 7ce8f2f..285e2b9 100644
> --- a/drivers/tty/serial/samsung_tty.c
> +++ b/drivers/tty/serial/samsung_tty.c
> @@ -1485,7 +1485,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
>  	 * Ask the core to calculate the divisor for us.
>  	 */
>  
> -	baud = uart_get_baud_rate(port, termios, old, 0, 3000000);
> +	baud = uart_get_baud_rate(port, termios, old, 0, 4000000);
>  	quot = s3c24xx_serial_getclk(ourport, baud, &clk, &clk_sel);
>  	if (baud == 38400 && (port->flags & UPF_SPD_MASK) == UPF_SPD_CUST)
>  		quot = port->custom_divisor;
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> -- 
> 2.43.0
> 
