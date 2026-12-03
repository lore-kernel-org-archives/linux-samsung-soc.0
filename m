Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355003;
	b=j8F89xhJn+05wXwPtzM9rPGP60OE9/AX+n0XbGZkbMyXC6VCUizkCgb7muAiUmydg62T
	 0TQunSK4C8tAVY8gZLZ4ZIzm7ORIxhHbR7B/30tUnMo23F9nl8p2OdDh+iOhez2rpdoKh
	 qFmeqTyeHaJ9nnLCShujodzOM14aGia3z7+4ym2lhlNY2B4A3j8rpE2SyhKh25lkTBNmR
	 P+0qbjA+xEjdj6mkQeyYQhlYQSy/ZgbfxXJKU9rH2MZX/ihVMCkrjqUL7WQvkZoffnwPg
	 Jld/QmL6xzDhvug/fYlld/0tyP8dHyKoal/H+YBJgO5geKoqIUNYxTr7g/YHll9Bjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=re1+8k/w9c2T1TdWo40Ug0rwCa909iLW5ZWDCO/rEyw=;
	b=THX+HD4S+nt4lwRE5xKMieZ1ia4D0F6HEhTBzQXGgAXL5LVpfMQ1VZQ/wmVT6+K1jxQ1
	 Nw5YqJIwBgVz0Ft9vPIGtd8GwdotYL40C91sn4E5RP7kUbSNdY1YCe4RNCFWUyBfb2p0Y
	 gMJyVsIvewrcZnkvgqX7ufirLUr119mWpsrq70NWL6Rdn5AJe1ek9lyAFU763vfon9jY+
	 xP7tMoQpMWTorpRtHck68iGN3kZSmh9mSLHp+40RN+PKVQhwqaGxMT6w2xmE9HMWe2X8d
	 7bBwyhiUtJ6wET0J99otiWz+TBcphHEPu1yHV+vUQWjT/edPQ8Ks/6caUzm2IOUqt3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rtSoTMdv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A09A606A32C;
	Fri,  4 Dec 2026 03:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rtSoTMdv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02281F000CE;
	Fri,  4 Dec 2026 03:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796355003;
	bh=re1+8k/w9c2T1TdWo40Ug0rwCa909iLW5ZWDCO/rEyw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=rtSoTMdvqAhYk7ha1NCLLiG81CIOvA+WtdL5/T2E+u7mxmW/uI90SpIFYW5qbJR1v
	 W27e8lquMce/ciepw3ApEcobxLwQQMlKZOC08RVNMsDg8Ox1sqIdDwF0SkZQ8op7Yh
	 22rK9tulH5O1CBjaLy+2LdFppJUo5dsGuXgTGmgE=
Date: Thu, 3 Dec 2026 22:12:00 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-samsung-soc@vger.kernel.org" <linux-samsung-soc@vger.kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Neal Gompa <neal@gompa.dev>,
	"asahi@lists.linux.dev" <asahi@lists.linux.dev>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	Fabio Estevam <festevam@gmail.com>
Subject: Re: [PATCH 0/3] usb: dwc3: Let glue drivers override all dwc3
 properties
Message-ID: <2026120339-urology-thaw-c27f@gregkh>
References: <cover.1795559405.git.Thinh.Nguyen@synopsys.com>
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
In-Reply-To: <cover.1795559405.git.Thinh.Nguyen@synopsys.com>

On Tue, Nov 24, 2026 at 10:59:13PM +0000, Thinh Nguyen wrote:
> struct dwc3_properties duplicates fields of struct dwc3, and glue
> drivers can only set two of them. Define it from struct dwc3 with
> struct_group_tagged() and replace the properties value in struct
> dwc3_probe_data with a fixup_properties() hook. The hook runs after the
> DT properties are read, so glue drivers can set properties that DT does
> not provide, or override DT values.
> 
> I used AI tools to help review the code and polish the commit messages.
> 
> 
> Thinh Nguyen (3):
>   usb: dwc3: Group glue-overridable properties in struct dwc3
>   usb: dwc3: Move sysdev selection and clamp out of dwc3_get_properties()
>   usb: dwc3: Allow glue drivers to override all dwc3_properties

No longer applies to my usb-testing tree, can you rebase and resend?

thanks,

greg k-h
