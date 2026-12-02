Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DD5606A681
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=x4kRqpoK;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IQijj3Rk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BE4C5607AB;
	Wed,  2 Dec 2026 10:45:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yH1WVLF6d8eE; Wed,  2 Dec 2026 10:45:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BE6C56078E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796208339;
	b=rWhSjGH5suTeO4Fb30qUaZ/kHCCx5le0tmOrU6haKGHpD7FZ8zfeYnkestUS/hb/RLLd
	 LFhi0CpXbHhaIaqci9OvHrnqb1dzuPG07w3gZykqRFagUcx6HvOxNBao2W8JgCGGT9noC
	 Nb2oZP8iNjjR+oyly38LDvbG+W90+XFKCCSw2ElD7vsvVHUqK5UWu5AOH+UqfEwVk/2RP
	 lu8w+Y6wV1ou4M5XK/I1T/1y0hvyHHT1LwsBbWZqc/46WUB4CTCkj3hW880zKsWIxFuL6
	 cxe98XDN5462sHkW29Pg/+BH/qJ8abuqcINB4dYuPxOmv4Avml8OdxTNysIH1nQAKAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796208339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mpcYNU8nTndEyoHfcwKo8Qb1zztCPoP22UntzBWxgsk=;
	b=htKTBm4PE461jOMT/wvu2YO+HHNdpLQlkSFpknR25cz9xtWXaMLSAy25xkqRjL8PByGc
	 R5YRsm7xU5j3KUBVHE/vIYHl+R6uHE0c8ReA8PJyR4sLX9nE2vcevoBQsjTb1CkUr8Thl
	 jOFzS9V7cAK9QtVaEV41WjwYWQkEOTLWTs1qgeCAx2cTHc+rnqtxlkdJjLyIk2SUIvGRa
	 kaOB8xUaea/nyLrlbJSoM4+XHkjmX7VGATOlnfcn1UZpK6SQW02+IyiPrj8DDfGGgUaFR
	 2cHfHGi+Rib1PJ1DKL+9XfuxbH1bamJGh0HE4eJDOUSK7EJUIALIDpi0eF9l+cVP02Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IQijj3Rk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796208338;
	bh=mpcYNU8nTndEyoHfcwKo8Qb1zztCPoP22UntzBWxgsk=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=x4kRqpoKvaNvCiY5U47Nog11af+VEXLqO2P/RKBO6eIJC3nzFmfujjT2J6hVPw5KW
	 FPHDxXrYNPMAA9zTdrYkyuwD7g6Wf09XdQgD/+Toy1/6BwfVCEHt8zrzCO8W098LAu
	 y7EtxO1o3IOKVKW1jgZ3DJSmueFjwLK5wSBLiqGfUzsvYvosjD29cxinLIv58cTzqx
	 C9g7aKAdRwZTDWG9AfKXEX63rvS/aBCcvvEW80d38WcA+1WfUiqPFrcqN0PAltLNt8
	 jyQsT1v0rJLLa4FNsom24Wh5ca+F/OC10F5Wnk6tvivdl1yeNxx3hfqSwLeJHqW0Oy
	 hdlZcvEu66GAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BE6C56078E;
	Wed,  2 Dec 2026 10:45:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 15190765
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:45:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EEBFC6078E
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:45:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vzqIGdheW5ts for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:45:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 82961606C2
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=alice.guo@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IQijj3Rk
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 82961606C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mpcYNU8nTndEyoHfcwKo8Qb1zztCPoP22UntzBWxgsk=;
 b=IQijj3RkIbcDtxWF8xqUUJ5l48T+lIWawXwdD2nk52T4XIfc/RBHfJCthqAq/zcBZcfH1Q322vSzS8/3GAmisHP7AzVpKhlPBldgKHvj0VNtFnzoOS2bhiy7H+BHixc77Jjtd+QYZKZj4uzyIkh2niCDas/RoSs1puzVOQghNzhqH3eJPtGR9S3rh0B4xswkwgXaPQfemzuaQCsKRIn4LIn+bkarYgiQk2j43GEpR4uv4Ct9RYbo3x86iCZWw4ip8IIj80bqMS+HpVkfjxR6OFWzA4Xw1zQu1C7JuUzNYBrncoaoxK9tQcjoJW5/stf5WA4IqN7vExTuMzDMWg8K0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM9PR04MB8114.eurprd04.prod.outlook.com (2603:10a6:20b:3b7::22)
 by AS5PR04MB9893.eurprd04.prod.outlook.com (2603:10a6:20b:653::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:45:30 +0000
Received: from AM9PR04MB8114.eurprd04.prod.outlook.com
 ([fe80::cab0:e4b0:6be:b1d1]) by AM9PR04MB8114.eurprd04.prod.outlook.com
 ([fe80::cab0:e4b0:6be:b1d1%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:45:30 +0000
From: alice.guo@oss.nxp.com
Subject: [PATCH v3 0/3] Add i.MX91 9x9 QSB support
Date: Wed, 02 Dec 2026 18:50:33 +0800
Message-Id: <20261202-91qsb-v1-0-6b43e4a1821c@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPn3D2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFraVhYnKRrYZiclpaSbJ5kaWyoBFRbUJSallkBNidaqcxYKRYiVly
 alJWaXAIyQKm2FgDwJ+EjbQAAAA==
X-Change-ID: 20261202-91qsb-81cffdc7b931
To: u-boot@lists.u-boot-project.org, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Tom Rini <trini@konsulko.com>, Ye Li <ye.li@nxp.com>, 
 Joy Zou <joy.zou@nxp.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Joseph Guo <qijian.guo@nxp.com>, Johan Jonker <jbx6244@gmail.com>, 
 Vincent Jardin <vjardin@free.fr>, Alice Guo <alice.guo@nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SI2PR01CA0010.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::12) To AM9PR04MB8114.eurprd04.prod.outlook.com
 (2603:10a6:20b:3b7::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR04MB8114:EE_|AS5PR04MB9893:EE_
X-MS-Office365-Filtering-Correlation-Id: f70771fb-99b6-45b3-bd23-08df50616216
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|56012099006|10067099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261022115727099003|261026121527099003|261026140227099003|41080700001;
X-Microsoft-Antispam-Message-Info: D/3+T8sKHKo5MQaeV11VCw6vaMNCDBvcU4RwZKxMXUFS6PL5HZW5Jzwrfi9tdhlx1tu65gUzaJJ7GoGUT+jptJOreoJSt7y2cGnx5dQTCrB26vF0hX7XAgqsXBODAL3EkdnitS55AX0Sbc9q/P65Mzh2WT8oMNBB220j3+CSxcwXCVynOeUKIExhszViKogCkWPwPTRwjslH9yLo42UyW8LUa+FQiENNbCQMbQNd1fg2FiyjZukh8WAALtNxlmfHfU5Uy2jmfNlDl/8UVrASw8ax95zZiyLcUL/7cDd0DNsk3hgUja3LjvoMSqhgNceVRUohXDLVBdKot+3sDdATlU136CWBOrdgr7vjOIU0PyyS0bTdoAeRT7vqPOY5sJmbCaAMX1kd5QZ+JXjmgWS5aJJq+nWEUTt3dMLhjfG3wPN+P6QPoGJBnpoJNUn2l4uU/dw7RowJ2kf7JEcYCIfwbk3shMI8S11rZSYzPwxNF6+rnZyuXgGqY/RntR+Tg9Y2bxtyflO93k546gs81cmEypu3MhUgYGVPbmDRpSwmYZPhuhsbRVWoxi0K+L8oCdTt/k2G8LDEZbkXRSK6tYyKEYBURJJAMVZq/elKHrmk4eyOu+WpdgypaC2MUgQWJ457OyBoXWxcn5KXZeFo4WRT4CeKQR0oUN/1uSaV67PSyu4QLkp9R1gZeT39e4anFM3nFydOlJGcAXu+JIcEp14HUklMpsPP32O+480I66OgZpE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM9PR04MB8114.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261022115727099003)(261026121527099003)(261026140227099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M3MzaFc1NmM2aTNhYWFxQlhGQVIvcTNNR3FnMUVYL1JCamVFL3NlTExhTmlj?=
 =?utf-8?B?MWVLVHRCZ1F3NjdUd0Q5WnY3YWZyT016OEhORXJVTnVRL3V5VFhhaE9NMkN3?=
 =?utf-8?B?NGRQUnkwa0ZSTGFiR3oxTm1PYzlYRUtmcUpyOElQRTJBNVdYWHY2Z1czZGY5?=
 =?utf-8?B?akxCalU2SDFSM1c3d3kyR3lRUlVpd0V0Y0I0YWlYNWJuWUFmWnIxdFRoS3ha?=
 =?utf-8?B?UmY0TkYvM1VYTVREaGhIOHI3b2MvYTFUYUhRZm95a1pHVEJjb2lENXZwTzJZ?=
 =?utf-8?B?MG92c2FJTWFadnprNmVvTDR3M0VFaERpYmV5eXI4dUZYTXhvNFFWbURFWW83?=
 =?utf-8?B?WHZkQXl0WHhmeklZcVljMlg4UmJtVER5cFhXbVp4Z2tDOGlZdHhiUlkzUUVs?=
 =?utf-8?B?R3o2Q2MvNFVjVWhWUGRTTVlhU1crMTcvZ0pjajVaUDFKVGhaakY4L0RreDZN?=
 =?utf-8?B?aTE3YmZYUExqSWpRR0tsemtPVWhod2ZoYk1sSEUwU1F2ODlacTc2Y0ljem9h?=
 =?utf-8?B?SkRsMytrUGpkSnRDN1drbXRLSFI0Q0Fnd3gwSGtFNTFIS0ZaOGphbG04T3E5?=
 =?utf-8?B?aDFzb1dWaVBOWXAyejl1cGI2V1ZmY0NJWkIrSVJSaW1nYWYvQzdabXFNZ09p?=
 =?utf-8?B?MlE0K3lLeUI3M3JyR2d3L3V4V0hJbXBnUUNQTldOdWQxN01RQlJDcmVBdXhP?=
 =?utf-8?B?MjJ2c0RvS1ZzdjR1d1BpdmNxbVJBT0F0bVNnOXVENCszNVNEc0pvUGpPejA1?=
 =?utf-8?B?ZGFwRGV1T2M5NDRPcFc5dnVhR1J3aVlzQ25oTWtsTnVVbzZxeDZ4UlZKeEI5?=
 =?utf-8?B?Tjh4Ky9uTlRUb1JGY1FteUlkTzVMZmpKbm1wdEpJbEMzaU5QVFdYaExiOWI0?=
 =?utf-8?B?cWRoZlhhaCtxcWI5clZ3TEZqVjNPVzZFdjVHbWdBVXp2WkFJdk1EcVYrdGZN?=
 =?utf-8?B?NU03RU5IV3lMYnNoS3RxMXRDV0tnTFdTMXErbzJUK0liQm1mVktOYVV2ZURh?=
 =?utf-8?B?dXFuMnVGTWVGNUJ5ZjF4Qm5vTjZodS9jbExRTG5scEUxamRYZHB3b0diRktY?=
 =?utf-8?B?eWVVUDkxMFZVVGZJLzEzOWJSSVpuWkl0eW0ydDN1b1lkY0VkbFdQeWJrK0tx?=
 =?utf-8?B?UndnV0Q4bk02SFdFUDZXLzFibUFKdWRENW5Oc0VUeThoMERQa0praWtHdmRL?=
 =?utf-8?B?Wkc1UUIzMHQ2eEpTY1l3Q0RvNjgwQ1FYQ01FZndpcHE3dmJ1cDdRL3JrWGNi?=
 =?utf-8?B?V1VHNTQ3ZWR2eVAzc21sVXMzcDZxVkV2UUxlVnJvZEk4aWR4TURlRjN6REVL?=
 =?utf-8?B?OWJFT2dhK2pqMEd0NkUwM0tMMUxZSURkaXpzek1zT0JQNU5nUGRoUStaRU9S?=
 =?utf-8?B?ZTU4aDVjbHNiRE9sUFdvdkt2ZUl4K1BlTm11alBuZWZVRktXWlVOU1FLRXZW?=
 =?utf-8?B?aHQ1NGdkQlVPb2RNbDRrNXBDRkR6QjBxNGZFbDhYSWF3MXFlbFdjOU1mV1NE?=
 =?utf-8?B?Qk92M3lMT0lDL2wvTFAzOUFtZXFkbjFOS1ZxcDJQejY1OTJmTWtaQ1cvNklR?=
 =?utf-8?B?QktOMkNVSmd1QVVlbktEZjUvaXlqazVwcmZEbkhOWlo1MVhzb3BzYjY2ekZV?=
 =?utf-8?B?cHBuZ0o1ek93SEU0U093TDd5SGtVQmlEOU9nblNpSUp0OWhMR3FZU2daMDBq?=
 =?utf-8?B?VEdheEh2TzhxRW1QOTR4ZEVTZnRVMnhYWUZyM0EwZ0t0OHp4dXFhOTRlYWRT?=
 =?utf-8?B?aUE2Wm9Ka0FJUGpsS3JmWGlYU3RUR3B5dVhFank3SkZyL1UvSk84eDFIaVhn?=
 =?utf-8?B?WjRHaytkUkNFTEtYTXZxWXlac2dXayt0ZWN3OWxGVWNTQVBIMVFOYUtrNHo3?=
 =?utf-8?B?eTg2b3MrcVgxUTF4NzFOQ0FDWnJsM3lSOEpqU3hZN3Q3Zy9iVUpXQjcwSTNT?=
 =?utf-8?B?cHE0TytTRERxazh1V0NGMkFZSWF0S085UDFCKzFwR1d2clRGUHFqemNjZGRt?=
 =?utf-8?B?Mm96eU9ybEFVZVgwbUxtdnJ6bXZ6cW5ma1c1ZHUwbW1mYkdRZFhEbUFxd0U4?=
 =?utf-8?B?Y2xUYWFrS0RCY3NVbUxFQ3ZYVWptbS9hQTdyZldTZitwTk1zUWRMdy9ISExL?=
 =?utf-8?B?eC9SSTAvVFl4K2dvQVJxalVjZEtNZndXaUNlU2lmQjNrbzlJb0kvN1pRSmVO?=
 =?utf-8?B?Y2FQS2ZYT3J6MDZhT0Q4ZE1JWmJEenB6MWZQS1oyVzBaTVdpdjRQdkI3UGNN?=
 =?utf-8?B?NFF0bXBoVzVMY0RZSTF4RlF2bVFvUzdpU1M1dHpiWUVSTDJTRVFWNVZvSHVa?=
 =?utf-8?B?VjBPczF4V0NlRy9oWVY3aGo2ZlNJOTNvMzhPMWVKaFh5cGxjd1NNb0hMNWlT?=
 =?utf-8?Q?e0zTizbx4jt0QgWGBLqE0Tl7xbxwbkeGLyHvz?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f70771fb-99b6-45b3-bd23-08df50616216
X-MS-Exchange-CrossTenant-AuthSource: AM9PR04MB8114.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:45:30.2236 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mFRiCRxrUVUdBFsdOxHuQZ3zxk7m5v9AmDydnAaaxYXhNzcmSwIRcp7q0S7TFjguR0Johos69cBNbzuob8rlC8l3T7HawBt0fERaTbKl4IIT2AmbUZbof/WvrKiYr5bq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB9893
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,T_SPF_PERMERROR,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds U-Boot support for the NXP i.MX91 9x9 Quick Start
Board (QSB), including board initialization, DDR timing data,
configurations with and without inline ECC, and build and boot
documentation.

The series first introduces common PF9453 voltage selector definitions
and a reset key timer mask. It then adds the U-Boot-specific device
tree and board support.

Changes in v2:
- Replace board-level GPIO initialization with device tree GPIO hogs
  and enable CONFIG_GPIO_HOG.
- Replace PMIC voltage magic numbers with named macros.
- Correct voltage unit notation and clarify the LPDDR4 supply comment.
- Fix the RESETKEY timer comment formatting.
- Correct Trusted Firmware capitalization and flash offset wording.
- Remove the unused linux/stringify.h include.
- Remove the obsolete WDOG_BASE_ADDR definition.
- Move common PF9453 definitions into a separate preparatory patch.

Changes in v3:
- Simplify imx91-9x9-qsb-u-boot.dtsi.
- Remove unused CFG_SYS_UBOOT_BASE definition from
  include/configs/imx91_qsb.h.
- Replace 0x40000000 with SZ_1G in include/configs/imx91_qsb.h.
- Fix heading formatting in imx91_9x9_qsb.rst.

CI: https://github.com/u-boot/u-boot/pull/1091/checks

Signed-off-by: Alice Guo <alice.guo@nxp.com>
---
Alice Guo (1):
      power: pf9453: define configuration value macros

Joy Zou (2):
      arm: dts: imx91-9x9-qsb: add U-Boot specific dtsi
      board: imx91_qsb: add i.MX91 9x9 QSB support

 arch/arm/dts/imx91-9x9-qsb-u-boot.dtsi          |   29 +
 arch/arm/mach-imx/imx9/Kconfig                  |   10 +
 board/nxp/imx91_qsb/Kconfig                     |   12 +
 board/nxp/imx91_qsb/MAINTAINERS                 |    7 +
 board/nxp/imx91_qsb/Makefile                    |   16 +
 board/nxp/imx91_qsb/imx91_qsb.c                 |   51 +
 board/nxp/imx91_qsb/imx91_qsb.env               |   98 ++
 board/nxp/imx91_qsb/lpddr4_timing.c             | 1998 +++++++++++++++++++++++
 board/nxp/imx91_qsb/lpddr4_timing_1600mts.c     | 1998 +++++++++++++++++++++++
 board/nxp/imx91_qsb/lpddr4_timing_1600mts_ecc.c | 1998 +++++++++++++++++++++++
 board/nxp/imx91_qsb/lpddr4_timing_ecc.c         | 1998 +++++++++++++++++++++++
 board/nxp/imx91_qsb/spl.c                       |  140 ++
 configs/imx91_9x9_qsb_defconfig                 |  154 ++
 configs/imx91_9x9_qsb_inline_ecc_defconfig      |    3 +
 doc/board/nxp/imx91_9x9_qsb.rst                 |   69 +
 doc/board/nxp/index.rst                         |    1 +
 include/configs/imx91_qsb.h                     |   19 +
 include/power/pf9453.h                          |    8 +
 18 files changed, 8609 insertions(+)
---
base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
change-id: 20261202-91qsb-81cffdc7b931

Best regards,
--  
Alice Guo <alice.guo@nxp.com>

