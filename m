Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632695;
	b=sgHAYJ5udnd+tZrE7a7TxzTOhUjRZbk+Dnb1EKDRcO4aLjIrg7H9zyFgZkIV9twoC4wh
	 YZtu01LCE0OBS5DOwmRE84PzRAf/3iYE4hccJmvNt3cYpN8GpskF4kXeVzVYYp/Wri6/+
	 MImNsHwzn01SgDNlqHw3f+opAAxTcO1cOtldv91HjSvSmv16CxW5M3X0Ljr6Efize2vFF
	 zlJUKTbNhuSS1o9HjBQcD6mXZ8jQu8DLZQkgXezsx4EkUabJAv+6yOJL70Ds/rm4SJ4LO
	 qoKIhJAAOj3jquXdnlLGHanHDQUHWKfVkI9QgVvsbOyBS6Hxhq7OMc96q3zlSjatTFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632695;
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
	bh=B2Yb8nxcIyCDHPi6oqSQYEoEY8FCfhdQ1h0xSMNDajs=;
	b=DZicFF0I0NpBMbJVKEtpv8OJ2up25UZ3LIWRyB5tNpMW/Fuq4OrGkhrFEJOenDLdohPD
	 G0LR73FmsW1tm/Zqwp8PzWjEROvv++oLEuKuTaUMyigWFAUiNTG4EYHS76swg64dm+G9B
	 G0lCKupTTuNMStTtxnz9QIlzFwMcwWyBbqMWvDaGqCDo5vO/5nGbUKnXNdRCfdIa6tVLw
	 KO/uAdJ/5FApP9w3f/Gf7uARNB2su3nPMXGcbJT6LjGvJ9Lzu4hACiBdTZ+sWiy9BmFW9
	 4wp3f0Kr1/xzyYIhETKVbggik96kuTxfPIT5HJlqFd9hOJCOMDcRUDrTTnGB7b/eRLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b="LodBnmo/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.28
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013028.outbound.protection.outlook.com [40.107.162.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F528606A335;
	Mon,  7 Dec 2026 08:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F528606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=LodBnmo/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SNScT6YFg4kYtwr0g4awbKkkD4Izk3AyqLIHGpWnP+TmlGPce8WqsYC6kkSXJarN0gaDrPVY1rW7MnkaVk2zwGKQ/JBFFsm7KLnHqwFEwy/Omfcb0PbDddjmhHOcMM6JQXugZ1MsqAiJe9L8UleLweIAVW5EXSeOHlmzOgjTLfA/37CEhtbOZYf69cHNM6RIh24StIcPKzgOzO3GlXR2cvxWOosRHFODKeReiZ5udIRPAbqQUwoOH+QHEa020J41KN7sewCeEeU8Ad2HqgwM72lulE+pZWPv5KeUDOYDYueRxkSkOCbMu/sc7b6AJbr79RPrpUuYWc7ARNHewy4cuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B2Yb8nxcIyCDHPi6oqSQYEoEY8FCfhdQ1h0xSMNDajs=;
 b=PLjb5uqi4UucJNcQUqWQrCdVTGWsawRwsSrqTT6qtvBU/Ypzg88aZqaulbpakiylWNp+sTyArt1iTf4QkErSC+1caOsW+CgZLRhAuBJNh2cIL7CO1/OqRMLzRIyhxqDmvh7M1msE3ZEHRJ9F9xcl4UR8PiQJXwtEbPhvSRr/hdVCkvApoRW+8t9oeV1FkP7hBBcKChn0JhnrKWX1IMKX8JvSBt7OryjjBs0WXNtKYNCbaoWL4a8KP6PZHyKDU6auw4n1VCM3DIqK+m+zVOD4jPWBj3mg2W4iqyRpT6758Jg1jRtd/J7DC4o6gRdWF1e3HK0oqE49CAbmh9HDjUQ+yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B2Yb8nxcIyCDHPi6oqSQYEoEY8FCfhdQ1h0xSMNDajs=;
 b=LodBnmo/1KquxprqpDv9MKRHImuJX504woXY4CYJEO6HZP7ZkRBikLy1bNGVESkW7xBUm4hv7FHR0TN/p0TcgVTcCOABEMjMb7Yv7v1/QdlIUR3BlJHfMYpalZqsSBhg7dorekxUfFPeQLHdWqExTm3aDFVnIjKv3qH/eN05fCE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by PA2PR02MB497010.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:10 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:10 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:23 +0100
Subject: [PATCH 10/22] ARM: dts: samsung: exynos3250-rinato: align
 multiline properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-10-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=825; i=henrik@grimler.se;
 h=from:subject:message-id; bh=llsvdw3B6maIEuizBPMYv3d5/ZnEs1mfLBt34Bmfsk8=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnAuIjFkcnrDs2CoCxXCfo9FvZzNwQYDZQNEE
 e01iQrSAjCJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwLgAKCRCwB25JC3Fh
 a+l4B/9EprOJlQ5hdwjU92ipQ0HOWMP6boZ0823TKV07qgKb8q6mfka/VDvcNb8dSxlJuL/7If6
 UJfryBJiowyj/xG34tGVfrFKIYQQi7KAE+0uZx1GQxfMex+13ERA5q9pkaen8vaOYlliggh6864
 aQ1HP+gKa7n5afro5UlrfVi7lOCYUIhb+SvTBSHYJnzXArz5TJ9JLYJ/NvLoSeJ+dWl1SnuF+dI
 6DIGUUls8brh5kAlpm87Ei/s2lhUTheXQ1OkxidngtylGPU7N462y3b1AYx1rlya3QWGS2QCgvE
 7McqbWaEcqtEKb0wDBqe9xA2JJPQVI9I/8U/iddSM+sWafUZ
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV3PEPF0001DBFB.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::30d) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|PA2PR02MB497010:EE_
X-MS-PublicTrafficType: Email
client-request-id: c3561759-d63b-4278-a311-dbc0b9d5f21d
request-id: a5bc2be5-4051-4917-53e3-08df543d6cc2
X-MS-Office365-Filtering-Correlation-Id: a5bc2be5-4051-4917-53e3-08df543d6cc2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	CyGw/CVheSvmx0rIM65ntGq81yBZR53UWEmFMKLeWqu7peQI3VTya9/Gjup5wAKGdGFooFIWtP/YHuLaVZa4j6NKAunNBr/TflwBGbjN5hKUVYfdhUxVM0sQnwAeE8lCXlyzeKFmtzxQ1jVLxnGwdnOHovoNj8Keb96DNrS6JWWJxOXmjIO23X6lMJ1z6S3gpUPVmNua3cPddAdA29uNqetS7kairy+j+dQIg8fxcPt2s897U645rRE1PYeDsw8sZrcAONx1l3h24oyMXZQutu9HIkk/5BaDpIVcZCNFRY/cNwRs03pxrLIOYgu7jydN+uii12J7rXbCPDum/SqADXrMgJNXUiF1PGaZ5pWcpSqABLbLaBV6S5kKRvIJDi0+LVZBYMWk9Mvvz7Qa5wb4GNcEF2xqzKfzxQF6jfRCpYM9GGqw6rw5yg+Pma31yGmu8sYYIQafv6Gq5JuHaoH1mbHRRIjwc3qCXyMTaJ6qOQZ8e5eY3fc+drN8baP7rKyyxPjkJQiB33zq12RYDYLnp1Pb90EnXDExBFoXgmjU+ncBpOeDT1xEpT2lUNxtblaC2+uz4f7Qj5+v2FffranL+10QKV/axeqv1KNIkoMzsn0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q3dCdzlDQ3lGUHdzcW5vR3d1NWE2QVRvMWwrR2lpK2NQVjJCRXNWRCtFOE1R?=
 =?utf-8?B?SE1tcFVFTnUvVjdqVSt5QVBqU3RtbjBQUHRFZ3A0YlZpYzV2Sk9pQWJ3U250?=
 =?utf-8?B?YThJaWlvSGRicWk5TG42L3lkUU9FQ1FhcExWVnF6TlpITXZVQVJvcnZTMXgy?=
 =?utf-8?B?cGtURVNXRnM4Yk1CKzRTc09nOXY0Z1ppSjNnc01DZENzQWVvM1A3ZTdRNUhU?=
 =?utf-8?B?WWVlMnQ1bXllKzNUeHA0OXQzelFCU21MbnhnMVphdjdLek54blRjUzFrNGtG?=
 =?utf-8?B?NFhaaDJOSEdsUlJQMTliWmJucGdXSVI3ckZ4c0JqT1haQlg0ZElVVVNsbHdU?=
 =?utf-8?B?T09qUVJaS3VHTFA0OHFCSGdYSktmUFFkZmYxcm55V25EVzJXR1RpcHpWdFpw?=
 =?utf-8?B?QlB0VkJ6NkIwZktwQmhubmxNZnVVRlpOV0NjNFB5K3FqallrL2ZwakM5aE1i?=
 =?utf-8?B?OUZQUVJpQWNNdjVSc09kUy85dDhNcm1ER0RGazBOQlFaWUkxalg3TEl5NXgv?=
 =?utf-8?B?L2ttNmV5bmJENjZmZG54R3FCTCtQVHFOMU9JYjdBS2RCMlc4RzhJcnBxSjVr?=
 =?utf-8?B?NG9wZ0ZWWUozaS9wdGp4VUU0dS9KdFJEOXRoVlczT1dSWUN6a2oxQkExRE1C?=
 =?utf-8?B?dnBrSGdLR0ZNVE1SZXBXQ3Byd2JsMGxrOENKMEZkV1ZWOERlTUc5ZUhTeEta?=
 =?utf-8?B?aTAvZG4xMW5rNFpxd21YMm9BSWcxM1VNcFVwbWNwWk1YZ3RMWjVhY0Y1VmZY?=
 =?utf-8?B?MmNTa3c5a0hKTTRYUEtZclhYMk0rcWY0MXJ0cmdWUE5PV0tXbVNXUXM0K20z?=
 =?utf-8?B?N1NjVytqVm5RVXFRd3o3L3hNbzdRM09abWJ5ODR1WVRmRTFMb3BkcjkyYWlp?=
 =?utf-8?B?bnJrRzlUS2J6bHNjYmlTWVRnRXE5NWd4STllZTJFY2JlaXZTV2lwZDRYa0Nh?=
 =?utf-8?B?ZDd6QTllTnRPMlNpRzNBbDI5QlhPSWNmaHpVL0xrMFU2Mnh1eVBrWkdHRVA1?=
 =?utf-8?B?MkRCZ05PQnFEK0IwVWcyd2phYSs0ejRkR0xld01RK0RKdWY4eUJDQlhnV2hk?=
 =?utf-8?B?TkdTZFdyZzdDaGxyVXd6YW1XOFU1WlE2NXk5LzZtc3NMTG41SmU0WENxdlBl?=
 =?utf-8?B?VHVqSk9TYWM1cndiWFZHZk5RTk5VdXFHUFZXUk1TL2x1K1ovK0pETlNtckI3?=
 =?utf-8?B?Yi9xdGtGTlhnaHo4dnpIYm5uSm4xRzdpWThiNXljZGdzek9KNFA1WEtPZnpC?=
 =?utf-8?B?K0NYeXAxdE9tM2RPV3ZiaVRrWEphRCtTTXJjOGd0MHJTbVNaNWdNTDJCWUVC?=
 =?utf-8?B?elpFVWdsK0NXajRsaGVUQUNtS1FvbzRBbHlIR05OYk51Y2VWdmM1TlNUMVhE?=
 =?utf-8?B?V2crVFZVL0RPallYVnNqZHFuMzR1SUxNWFIwMkxYS25qWHlwRmtncEpjVlBU?=
 =?utf-8?B?QUh0NHFDL3ZBaVhhb0VRVFBlVmxCd2U3eDhpQVluWkM1VE1kVzJtN3dJSEFa?=
 =?utf-8?B?QkFlQm1RNFd4eHNLNnI4VUhtUzlJamNxL3k0WSs4TUtEWmozM042ZS9KZGVY?=
 =?utf-8?B?UmY2TEovNXRGMk1jRkRDaXBTMFZjQmlVbWFrTXVtcjR2dFh5a2FJcmZsendl?=
 =?utf-8?B?UDZodlVaUmZqQTZ5Y09PSlJnMnJ5ai9hKys1UFR6MDRnbWJSeHJhQ0tma2dG?=
 =?utf-8?B?Z3duVGg5UUR0M0lHdy9WSzdaSldXVHBIL2t4dE5SMnpQOVZ4azA0Mjlocllw?=
 =?utf-8?B?YUlVVDR2RzFaVHM0OU54Ym1waExINXFHQk9tbkRETkwrT241dG5iVy9QMHUw?=
 =?utf-8?B?UWl2Y3ZSYWtpV1lpV0dTUGVKUlEwNTJvYUl4Z0NyZHNwa1JDV3Axc1cza2dp?=
 =?utf-8?B?U0toaFcvM1d6S3ZCZll2YmpxeWJ3QzNOVWkxVzZFcnE5TjBTL1RCdUU0c1M3?=
 =?utf-8?B?Nk9ucDFCb0tYUVV4cy9DZHg0YVdHU0toRElwUHhxSWdPdDE3TWp5azZ1RTZq?=
 =?utf-8?B?NUxabHlIL0Vnc1o1R0RYbXV6WERKU3lnU0VwaFBra29CZ1krTUJiMkZwT2Jn?=
 =?utf-8?B?Z2xEaEZUaG1XY3NOVEV4R2xpZFo3OXEzUHd1NmNFMGNjVjFvbXdwL1BmQXVP?=
 =?utf-8?B?RmVWT2lyNDFGUzJ3d2JCOUlQbEVTMlhKRklkQ2RZb1lCR0hTMmJSL016OU5l?=
 =?utf-8?B?TU05Z0hJak9PSDRkbUswbTgwdFdaYW12SEJmaUJoUzVMcVJpOEZUa1ppcTgx?=
 =?utf-8?B?Qk9ZVlJnbGNoS3RBQi9ydUJuUVU1cEpOQ2Q0QUF2R1pRRUJpRnNBSHZyVnJ4?=
 =?utf-8?B?aEE0NlpMTlFSeWVEanNBUUJ5dFg2QVgzcTdJY2tsWjNQaUJydDVKZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5bc2be5-4051-4917-53e3-08df543d6cc2
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:10.6421
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b3JRU9RmC+y0kb8WaGyZ8hmyHC/g6SkhhFaCCDo+GfA059ZDOHpe4O14tIoEtxdnCvQd5SYhpHS3q81xAr0aIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR02MB497010

Multiline properties should be align to the openining < or first
". Fix it.

Fixed with the help of dtfmt: https://codeberg.org/whame/dtfmt

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
index 38740e771b1d..8b28857aa182 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
@@ -296,7 +296,7 @@ s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
 			#clock-cells = <1>;
 			clock-output-names = "s2mps14_ap", "unused",
-				"s2mps14_bt";
+					     "s2mps14_bt";
 		};
 
 		regulators {

-- 
2.43.0

