Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801671;
	b=koP6d31olcdFPUOvRqbAzicKgOMxeAixQ4bOKKIBHHu/5kdn2yg7G9JjmbRPyRNtCL8L
	 U7yhlJRd5DBFf7UGx1sPHOsvCaKlBKG7iwRKFmDJvmKg+8KpceFvvhb2Hf/yOkLYARYN3
	 lB6I6x4eP+Ow8xQlYS9lpP5ymJMTLRouwekXatBre0T7rFnBfy1blJtLFz+IouG6CG+oU
	 lM4V7xbm5O1WgfkUYJGTFus9XbOkt2N7HmG6kVuK5Y32I8rjm+xQs7g2i1VYx8qCGLl9s
	 UqzmX1lUuk7WR9QKatMihfrQ7jzw6ydbfctUL/RArbAyUrE5dAPQqFUrjEm98pvmjaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801671;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YeHXp6C1Mh1aUtoseP9/LNsPbofai88f1pR2aNpm9DE=;
	b=Xs4XY+Pe9IMbvbWIZmWYxDFMGyKf5D3t2hpyRK1RZOFPgvk4Wi5rRAmb3K7I02y2frJk
	 T+UMhJuSDtvcJW5liriTEUwGACfG4jrPCiC2EcUea69v4faubkGaGcIzyg4jmo9V0Gsbi
	 TXmXHHViVoh+hGeNKteb9j0IxxIrkbgOFtKzs/FikW80inT4Xemx0cvkdFKp4UlB8ww/D
	 cIfwTgXTAtfBXMt2g/IN8vVELbC5K1hYH2Gv95BDk2l8pnff1JOIQ5hvmvFFFcQ3AzDn/
	 LMww2EsCyd7QLLinl0MVTW2NcVr918zSaix+N6vqYIWmvFuwQNGRiOD7WRvheEvXRjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=DhvJd2fF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.65
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011065.outbound.protection.outlook.com [40.107.130.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA0F606A69E;
	Wed,  9 Dec 2026 07:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA0F606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=DhvJd2fF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hbYlQ5VZAdQcqd9WSRbuDmlutdacBLB0Mp4BEjC+kq5XnI5Eueq9Yj2t3uaGR2mKEUT3rbKCoWoXmIXtOFWW2eeei6392kwN1Wes/T6l5CKjlp1F4S9uMmiM33ENKn5AGR3yEZt5hv1zyRgqs9Qb52I4Gg0jMXR4nIkftLwAaUhbZGrQEUJ4VoMAuISUtPCVO4DrI3FHGn0qVkmA+8ktIJpnsoZMOlt1BW2NgMKhLIrRxn2a7Eka7hqN8XiK1K0QgIkkoFCna+inODon3qzMac9cNpIE/sbcpTUbbPB7cYOtcC/hNAiqMY7bNKHNs/w46mceZTLe4EHeYWB5R3aGzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YeHXp6C1Mh1aUtoseP9/LNsPbofai88f1pR2aNpm9DE=;
 b=psBEjEPbHxk4SdIA6gAXQu4GwBH1gS5NgCYpYzLcY7+t4AsEd1TUbY4HgqMfig2VulppgDM0Dk16IZkDmdTvdHjpqWbL4BScHqMYjhR/IuwCNtpuKc9UIxQCzOmJIXGfCMsslkmO40bMS/DwkmNlGjo6cfcwGeB45iKBqbPq0pBWu8wX0dnVDBQhgl9P+ft+5WozCXAuSH6XBbfMhlLlEL4IZFpz8QXfhj4HV91PUqdZhYmR+swo6Kz6LU+eRz16HlEzLGNVhu9q760FgyB/5SahaOu6Pi8HpG6ohwuK/aoOHDhuDo6nGtS7PLj/McRH/upVauWZ55K1+kWe8oV4kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YeHXp6C1Mh1aUtoseP9/LNsPbofai88f1pR2aNpm9DE=;
 b=DhvJd2fFKAXAVdpV0zHHvzvoeuVpeWOdFOHMOyFD8GOCrTGCWoqNM0X3IQXxuUVqYxNfs/5af2ptzOhhHUHVbGiscUhGc6zqnzhz1gDwlx6f3f8P5Ud2DYZnXEBF+X2SxZ/hNMuQp+MYJG0w32XAgg4TeSlFxMFjcfVi1eR2xnA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DU4PR02MB11454.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:28 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:27 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:10 +0100
Subject: [PATCH v2 07/22] ARM: dts: samsung: exynos3250-pinctrl: sort all
 nodes alphabetically
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-7-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13546; i=henrik@grimler.se;
 h=from:subject:message-id; bh=DhNljPr4K7BaSmSl5RRzBUMIacBwZuwo2AoEZ6Gq0GU=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRajQLWSsGxy7THxMDbKOJ22vahNLflvINFa
 zk55i0jvLiJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEWgAKCRCwB25JC3Fh
 a2TEB/4uGtWGgnVPczwhKhZhcxHmWA9Fzi5nMulUczXm4/2lbBm+tZCunDsngTmqbdk3rfWpRdu
 7Hc1tBuiqu0W/zlwh9F0ZJ6xtiFHROVpp3BE5AKYtkmJ71G8lP5yT2bXV+9akJ6V8q+AMmlXUYP
 +ILb9ttnOSGfg3I0AqcriIGggl2zDG5eYHUq8AF80FOX/A+fxUUz7LdMv4zk3Jn3A4vKUoA4/ff
 zi2KJbxnmDseeBhBrx66RpJ17pYUZ/5WfyuJrtvTaZRiX6hgJut744xtwDuaLOmXsvh3WHJnidE
 owfG5gbXkX6dvxyNVxVg8k16a+9vbLePjLiCsXzmji9wrh6+
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0052.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::33) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DU4PR02MB11454:EE_
X-MS-PublicTrafficType: Email
client-request-id: a88a0815-4853-44f1-9a4b-eb45a5c5ef44
request-id: ea6f3063-fb80-4c88-7ec8-08df55c6daf3
X-MS-Office365-Filtering-Correlation-Id: ea6f3063-fb80-4c88-7ec8-08df55c6daf3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261021121427099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	1xyoTdtbgQgK9WMZZhD16UlbIVuZJGytoONIGo1f15uJ8YhYc71gFJhemTWkj0kv7+dPurgP9v+3O268hpr/yqiBz33qsijZOFY4Sq2sl7I8tZMyqHbyrZNlE4OG7UvLh7YTBp1RBhCBfEciLKWrX09KWJ2lgpu75mceSISSjnLsJelq6sLQV3udAVQzBv15EeqUYPWytGaUW2TXZIyBORh+8v2/Ds8s+acPabroXxWZwrw4SdFLm0bbDF4/QzuVV9cIUpbX/ehR82RgdIgFFXaPTSEHGmORIcSbwJO0G45pXTwL3b4RdBSF5PjptClzrtal1nRii3U9/gTHy6IYwc7lNp6WDKiMqSRepjFrBvX8iZIi8y617ussAtpFtX+RonNoXcUslO62u5IjqoFn8dWi0L/2jT+y4vPogfJLfMHAblmx3qlZD8QgwSiRWilRBd66sMpjDNto5ikzMUCbsu/B+X0Tq2JCXSc/wWYBJTOVqmLbOehfa98HYLfzcJAy1HPbmKbxPxuyaE+bNbNgnYIyW4M6oszKqEfzNPWP15lztJOr8cTg++fo7VuXnG/CVRVuKsrQDhGMzfwxsCI34MUMHEZYXduMo0I9E4NIqIeeSCDNQ/2KgkXaYQFtqSvRFH+bip2rG+o+OZcvyWCg0Cg42HiywJuxHbQX7uzvqTc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:vi;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N1hUMjJ6SWduMmN2TlUxTkZBWEtqdFdPN2NEemJaRUxKNkpscElGTTcxTTJ1?=
 =?utf-8?B?aXJzT1hRaGVvZTIvQkg0bm5QbDQyRTRnRXQ0RS9zOEYydEd6MXlORU5kU1RO?=
 =?utf-8?B?cjcwUm1MRUI0OWl4Ti9UM09BVUpIZEpUU1hINVpjWUZ4U2VPYVJ0WksyNkRG?=
 =?utf-8?B?bWU1WFFVTUdacnlsYnY4RWxlMmRTS1M1YWVuV2E5MjBjZXZMMVlmOXA3bk5t?=
 =?utf-8?B?ankvUEJtOUpVbTg4a1J1bWU3WkZtT1ZmNE14cURsTVRIcjcxVmZ0MGgrY1Rp?=
 =?utf-8?B?aWc0a0tqK0xQUlA2UFZBOGp3bHZJZi9MYlZEd1VFc3BlNWx6WFlJdmkvczJN?=
 =?utf-8?B?ZlJnZWp3UXd1MGNrUDYyWWxNY3ZMNVdmUVhnSW5JaXdJWi9taEJRWWduZ1BT?=
 =?utf-8?B?VlVobStZTzRJRFd1SXRxdDdDNU5ZTjUxVzFKTWxpbUdTWE80M2ViNG9aUHo0?=
 =?utf-8?B?ZDByYVhheFl3a2MrYks4ekgxczBvbmVsVVU2ZjRrcGh6ZDJPZVdPOURSM2Ev?=
 =?utf-8?B?L0NETmpvY3ZhV2dxY0hiN2ZyYlI2c0hUYm5TVzE2UVJkTFY0R1hMNWw0Nlo4?=
 =?utf-8?B?U2JyRnlOUFNYRFY2TUdqb2RjME5WVll1MlQ1WDJvNjZBWnZ5ZDBXVHViZGxu?=
 =?utf-8?B?dWJ4OEJSZjFkVllhaENZUUM5QUZYOHdLeFJXblQ2aWFrNCt1NURsQlMzZVNZ?=
 =?utf-8?B?TGVLb25Kdm1wZ0h5RWpVTHdPTS8xcy9oZk96dVVPS2hUQXR5ZVRSekRiRExO?=
 =?utf-8?B?KzBlSDZWTGhEZmcrWFF6cUMvTW11Z0lsVWV3T1RYaDlHeDhDaTdRb3hEZTlp?=
 =?utf-8?B?RlZaNHd4M0I5QW5QVERIcG9yTFNYaWxVYWtrVHRqV2JxUzA1dS9RNWpic1F4?=
 =?utf-8?B?TWUybm96eTJ1dTExV0JGcEYrclI0dHJIN3RBTjhSS3VFWHlCQ1kxV1lGQVln?=
 =?utf-8?B?TnAwekwxUSttOXR6bmZsYjBaVFBPQUZMWHdyZHRkL3NLS1lUbld4bCswTXZl?=
 =?utf-8?B?WEhhd1Vicm12cWhaa1d3eGZFWVJnclpjZ2c3Qlk3cEI5RmFHMWQrWTRPZmYz?=
 =?utf-8?B?WUNnMHcyU2ljZUFWUE13SUtrVCt6aGxFRHNOMzJCK0FBbm9vVHpRQTRkSnFC?=
 =?utf-8?B?VU1xMTdwVTJDcE9neGc5OXFXdElaTlZBcGFVbi9Nd21seUt1cVFLZjdKTlJR?=
 =?utf-8?B?SDdmcENzazQzTDdOaEtnZldCNHVRYUo1QUNLeVFzdU1xRjMxZHEybnI4b1RR?=
 =?utf-8?B?UlR5ditabTRia0J6Rll2Nlg3bXZSdnVoMVlkNk9UWVM0eGNmSGFLUlYvRkJG?=
 =?utf-8?B?Z21GSXJuL1dLaGdNY24xUGlSc2xnVVd5UlNKQVBzUjZPUDluQ0t2NzFBY1o2?=
 =?utf-8?B?bnVVZFhudTVLVW1rUzFIVlJwVlFQd0tacUN1Sk90RG50dXdSSW9BQlRBTW15?=
 =?utf-8?B?Z0dSbTZHWGovN0EvdHRyUmw0OWFsZ05GVzlYQ0R6Q0VXVnZmT09VSEVxc3Ra?=
 =?utf-8?B?NXo1VlFRWTdYQ0FLcDZ1TW80YURIcUZoVFcyY1V0THpjbHR3YlpIUVltUk1Z?=
 =?utf-8?B?S0R5eUpTK1BBRkk5d2pCZHdHMFRKMWVvcmkyTHFNQWx6YllpZkN3K1BmZnly?=
 =?utf-8?B?QTFidHFPRlZlbE9MZGVPQWcwc1U4eGMrMVpmSHdMR2NOcmhDVW10NElmUExJ?=
 =?utf-8?B?cFlldTlaL0Z3TEQ3YXdzWGcvcTlCL3ZSdjUvWkN2YU55TVNEaEJnTXFVTmR3?=
 =?utf-8?B?Z3RyYkxNVjBCK3JxcVNVbGhWQXN1enVVWmFUVVNGSmNQR2YzdHlWaDJVSEZ5?=
 =?utf-8?B?Ym1RTnZOUDFXdlhUcTZFRWFYVDBGeWx0Q0tVUXpDL1c0SlJmM0ExUmhjWHNp?=
 =?utf-8?B?UFlQZUZVTE5SRndzdDBVeW9CcG5HbG5OVVF0ZWVxNnliTk94VjRDdXJ0Z25n?=
 =?utf-8?B?VTBNSWpCaDJqUnlLWWxHNlRPQVpiNExWNExpMUVoaDAvNDc3T2dMMEk5RjRU?=
 =?utf-8?B?TmlwclRVTkNXbmt2RG12aXpQVWhBN1RGN1UzSEh1bk11UTJxUEhtVUcwcVhy?=
 =?utf-8?B?QzZpL1p5SzRGdFArZXhRTUVPWXpMSUcwek9KWXdrZ2V6VDdCRTBTNE03OVhR?=
 =?utf-8?B?ZkcweEVIR3g2ZkFOTE55TlNKM1MxOEZiTENOVStWWTlNY09iSHpHYTBEOHVa?=
 =?utf-8?B?MWV3cmdBdWFkWm8zdG90S2h6MDNucnlpWlBmZkRwZlRNZGZIaVE5aDBESEw5?=
 =?utf-8?B?SDV1RVo0cEpabGNtL0VVNVl6NDVlQUJTVUIvUmc5VG9OSmRvaFpyVEcxc05G?=
 =?utf-8?B?SVQwc0RtaFd0WXlFSW9wajh4dVRUcE96TW5kQlI5eXJhWTNwdWlXdz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea6f3063-fb80-4c88-7ec8-08df55c6daf3
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:27.8131
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dh9RGVgh+V1agW5XN8R0YD0gKfMDpCc/LhcX5Dv9isUTGjfG9cFXnw4aSIyoYnuA95R8IdgW2uUoDYMbB5p1oA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR02MB11454

To make the dtsi easier to follow. Fixes warnings from dt-check-style
when run in strict mode like:

  samsung/exynos3250-pinctrl.dtsi:235: [child-name-order] child node 'i2c1-bus-pins' out of name order
  samsung/exynos3250-pinctrl.dtsi:395: [child-name-order] child node 'sd0-cd-pins' out of name order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi | 268 +++++++++++-----------
 1 file changed, 134 insertions(+), 134 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi b/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
index 3786e0b60afd..1e5517125d02 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
@@ -83,31 +83,17 @@ gpd1: gpd1-gpio-bank {
 		#interrupt-cells = <2>;
 	};
 
-	uart0_data: uart0-data-pins {
-		samsung,pins = "gpa0-0", "gpa0-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	uart0_fctl: uart0-fctl-pins {
-		samsung,pins = "gpa0-2", "gpa0-3";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	uart1_data: uart1-data-pins {
-		samsung,pins = "gpa0-4", "gpa0-5";
+	i2c0_bus: i2c0-bus-pins {
+		samsung,pins = "gpd1-0", "gpd1-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	uart1_fctl: uart1-fctl-pins {
-		samsung,pins = "gpa0-6", "gpa0-7";
+	i2c1_bus: i2c1-bus-pins {
+		samsung,pins = "gpd1-2", "gpd1-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
@@ -118,13 +104,6 @@ i2c2_bus: i2c2-bus-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	uart2_data: uart2-data-pins {
-		samsung,pins = "gpa1-0", "gpa1-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
 	i2c3_bus: i2c3-bus-pins {
 		samsung,pins = "gpa1-2", "gpa1-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
@@ -132,29 +111,29 @@ i2c3_bus: i2c3-bus-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	spi0_bus: spi0-bus-pins {
-		samsung,pins = "gpb-0", "gpb-2", "gpb-3";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+	i2c4_bus: i2c4-bus-pins {
+		samsung,pins = "gpb-0", "gpb-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c4_bus: i2c4-bus-pins {
-		samsung,pins = "gpb-0", "gpb-1";
+	i2c5_bus: i2c5-bus-pins {
+		samsung,pins = "gpb-2", "gpb-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	spi1_bus: spi1-bus-pins {
-		samsung,pins = "gpb-4", "gpb-6", "gpb-7";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+	i2c6_bus: i2c6-bus-pins {
+		samsung,pins = "gpc1-3", "gpc1-4";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_4>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c5_bus: i2c5-bus-pins {
-		samsung,pins = "gpb-2", "gpb-3";
+	i2c7_bus: i2c7-bus-pins {
+		samsung,pins = "gpd0-2", "gpd0-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
@@ -168,18 +147,18 @@ i2s2_bus: i2s2-bus-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	pcm2_bus: pcm2-bus-pins {
-		samsung,pins = "gpc1-0", "gpc1-1", "gpc1-2", "gpc1-3",
-			       "gpc1-4";
+	mipi0_clk: mipi0-clk-pins {
+		samsung,pins = "gpd1-0", "gpd1-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c6_bus: i2c6-bus-pins {
-		samsung,pins = "gpc1-3", "gpc1-4";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_4>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+	pcm2_bus: pcm2-bus-pins {
+		samsung,pins = "gpc1-0", "gpc1-1", "gpc1-2", "gpc1-3",
+			       "gpc1-4";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
@@ -197,13 +176,6 @@ pwm1_out: pwm1-out-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c7_bus: i2c7-bus-pins {
-		samsung,pins = "gpd0-2", "gpd0-3";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
 	pwm2_out: pwm2-out-pins {
 		samsung,pins = "gpd0-2";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
@@ -218,29 +190,101 @@ pwm3_out: pwm3-out-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c0_bus: i2c0-bus-pins {
-		samsung,pins = "gpd1-0", "gpd1-1";
+	spi0_bus: spi0-bus-pins {
+		samsung,pins = "gpb-0", "gpb-2", "gpb-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	mipi0_clk: mipi0-clk-pins {
-		samsung,pins = "gpd1-0", "gpd1-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+	spi1_bus: spi1-bus-pins {
+		samsung,pins = "gpb-4", "gpb-6", "gpb-7";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	uart0_data: uart0-data-pins {
+		samsung,pins = "gpa0-0", "gpa0-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 
-	i2c1_bus: i2c1-bus-pins {
-		samsung,pins = "gpd1-2", "gpd1-3";
+	uart0_fctl: uart0-fctl-pins {
+		samsung,pins = "gpa0-2", "gpa0-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	uart1_data: uart1-data-pins {
+		samsung,pins = "gpa0-4", "gpa0-5";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	uart1_fctl: uart1-fctl-pins {
+		samsung,pins = "gpa0-6", "gpa0-7";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	uart2_data: uart2-data-pins {
+		samsung,pins = "gpa1-0", "gpa1-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
 };
 
 &pinctrl_1 {
+	cam_port_b_clk_active: cam-port-b-clk-active-pins {
+		samsung,pins = "gpm2-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
+	};
+
+	cam_port_b_clk_idle: cam-port-b-clk-idle-pins {
+		samsung,pins = "gpm2-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_INPUT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	cam_port_b_io: cam-port-b-io-pins {
+		samsung,pins = "gpm0-0", "gpm0-1", "gpm0-2", "gpm0-3",
+			       "gpm0-4", "gpm0-5", "gpm0-6", "gpm0-7",
+			       "gpm1-0", "gpm1-1", "gpm2-0", "gpm2-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	fimc_is_i2c0: fimc-is-i2c0-pins {
+		samsung,pins = "gpm4-0", "gpm4-1";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	fimc_is_i2c1: fimc-is-i2c1-pins {
+		samsung,pins = "gpm4-2", "gpm4-3";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
+	fimc_is_uart: fimc-is-uart-pins {
+		samsung,pins = "gpm3-5", "gpm3-7";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+	};
+
 	gpe0: gpe0-gpio-bank {
 		gpio-controller;
 		#gpio-cells = <2>;
@@ -378,34 +422,6 @@ gpx3: gpx3-gpio-bank {
 		#interrupt-cells = <2>;
 	};
 
-	sd0_clk: sd0-clk-pins {
-		samsung,pins = "gpk0-0";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
-	};
-
-	sd0_cmd: sd0-cmd-pins {
-		samsung,pins = "gpk0-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
-	};
-
-	sd0_cd: sd0-cd-pins {
-		samsung,pins = "gpk0-2";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
-	};
-
-	sd0_rdqs: sd0-rdqs-pins {
-		samsung,pins = "gpk0-7";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
-	};
-
 	sd0_bus1: sd0-bus-width1-pins {
 		samsung,pins = "gpk0-3";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
@@ -427,24 +443,31 @@ sd0_bus8: sd0-bus-width8-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd1_clk: sd1-clk-pins {
-		samsung,pins = "gpk1-0";
+	sd0_cd: sd0-cd-pins {
+		samsung,pins = "gpk0-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
+	};
+
+	sd0_clk: sd0-clk-pins {
+		samsung,pins = "gpk0-0";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd1_cmd: sd1-cmd-pins {
-		samsung,pins = "gpk1-1";
+	sd0_cmd: sd0-cmd-pins {
+		samsung,pins = "gpk0-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd1_cd: sd1-cd-pins {
-		samsung,pins = "gpk1-2";
+	sd0_rdqs: sd0-rdqs-pins {
+		samsung,pins = "gpk0-7";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
@@ -462,24 +485,24 @@ sd1_bus4: sd1-bus-width4-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd2_clk: sd2-clk-pins {
-		samsung,pins = "gpk2-0";
+	sd1_cd: sd1-cd-pins {
+		samsung,pins = "gpk1-2";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd2_cmd: sd2-cmd-pins {
-		samsung,pins = "gpk2-1";
+	sd1_clk: sd1-clk-pins {
+		samsung,pins = "gpk1-0";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	sd2_cd: sd2-cd-pins {
-		samsung,pins = "gpk2-2";
+	sd1_cmd: sd1-cmd-pins {
+		samsung,pins = "gpk1-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
@@ -497,47 +520,24 @@ sd2_bus4: sd2-bus-width4-pins {
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	cam_port_b_io: cam-port-b-io-pins {
-		samsung,pins = "gpm0-0", "gpm0-1", "gpm0-2", "gpm0-3",
-			       "gpm0-4", "gpm0-5", "gpm0-6", "gpm0-7",
-			       "gpm1-0", "gpm1-1", "gpm2-0", "gpm2-1";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
+	sd2_cd: sd2-cd-pins {
+		samsung,pins = "gpk2-2";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	cam_port_b_clk_active: cam-port-b-clk-active-pins {
-		samsung,pins = "gpm2-2";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	cam_port_b_clk_idle: cam-port-b-clk-idle-pins {
-		samsung,pins = "gpm2-2";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_INPUT>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	fimc_is_i2c0: fimc-is-i2c0-pins {
-		samsung,pins = "gpm4-0", "gpm4-1";
+	sd2_clk: sd2-clk-pins {
+		samsung,pins = "gpk2-0";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 
-	fimc_is_i2c1: fimc-is-i2c1-pins {
-		samsung,pins = "gpm4-2", "gpm4-3";
+	sd2_cmd: sd2-cmd-pins {
+		samsung,pins = "gpk2-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
-	};
-
-	fimc_is_uart: fimc-is-uart-pins {
-		samsung,pins = "gpm3-5", "gpm3-7";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV4>;
 	};
 };

-- 
2.43.0

