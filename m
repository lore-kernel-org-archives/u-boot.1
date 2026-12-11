Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B85A606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hYSXefNg;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ZK2IMCZ4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EFC060A9F;
	Fri, 11 Dec 2026 13:02:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ouofnVZP8MnK; Fri, 11 Dec 2026 13:02:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 87DDA60AB3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796994146;
	b=AVBpQdC4/25+j+xPQ5Dq/5KN0/Re6rhLUZvH9feRTHO5J/dvl8PqL06/JZHoroOFd4pC
	 GBYr9T5v1iHjxTIbqXs9fRB/NTKWKnK9cC/Dzfa0N3IFEwMtoldfXLOb/Jbv/vHBU8jGa
	 026/kgB52F+WH1qjAzjSh+jY69juEinxCrzPvo9L727A34MjJjngO3tl2ICWACV5WI/1N
	 MYpsXJl2VOIUbwNpYICKHlFg10O2e6sW4O0vmbML0Gu2dXjq/2qP6E3i+F+cisTInd5QH
	 +pT3Wa40nvEe9aStDovQHFoEC8yqE3YYcLGikYSmJCLSWRP/TXmYUaGupbYUeImpd7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RpJSdTw6xNxcTTcuevq4NhK1ws+SizpDclUzovEg+uU=;
	b=ETEaI1da/wsu2r4Yv2eR/CdoDyOi3JGWLH38jQaRakqseUUhB5W2We4natRsabu5Ykps
	 5wN0EX3+Ohki+6Vq7gQZZv+lak5d/Jm8QVZERogINgjgHvcmPAOcxj+7cRI1XYdYCZvUw
	 aTYBsLIOeEvIxu2FGAMv7F2ViuA9PXU893G9d/l9Jc/iiacjPpk8Rk3fHNf0hKvCZCz7m
	 uKE8uF310m5JXHwv25SByZd6oCkvqppTOju/Qv4FjHb6FpXU7nMlDuiH58qbiO1SjYAw6
	 k+7c4XqdmldlseiyllwfqvdaD3yiPihy43xRp79bol2NNdyxfuuR7267NFabuVJZavA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796994146;
	bh=RpJSdTw6xNxcTTcuevq4NhK1ws+SizpDclUzovEg+uU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hYSXefNgOhJDm8POe631PwvLqa90pra58G3j9uiNscqc6rlb+DYlolgSJCvtLYvwg
	 2tv6dAILcdyiuH1KboA0Tn2rDF/w6v7XNntk59IeWWeZm+p6PLBVLbTb3Fg3wVodri
	 7UeSFVWCNVCsmtus6vBMeGjO2c9no8QcE89E0fSh5MWAneV4aewYUaKK0fATihCNv3
	 Gntsgxlp+/nM+XFjm6+f/Y1OFi7kdp7Ebwu1wVS91K5PLevRPB6SssB+z/aNCCSjDT
	 o1yM35l/hiZ3qObF6OlcpIrM2fsmQ8H6CjgRLCPgPzThfTsCasQE2hrsxehg/h+Xlz
	 uvhwPDtWQApNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87DDA60AB3;
	Fri, 11 Dec 2026 13:02:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 06378762
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:02:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EBCFD40AE9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:02:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VOKhdzGvCnEa for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:02:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C96E340AE3
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=vladimir.oltean@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=ZK2IMCZ4
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C96E340AE3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RpJSdTw6xNxcTTcuevq4NhK1ws+SizpDclUzovEg+uU=;
 b=ZK2IMCZ4hNOYH1QwsDgstBwenmky/agwRJVa/dhLxpmKndTPP2HJY5gxpT395CbruJ02dM585EfwSyN6DLkyEncXks7ZRM/L4Akg57EP+8JLd7BAW+HltfpLDBdbQGkQK73BET3IYr6TzYr6h3FWNdqoBWPQSXUcrOdH3dZkI65TbUH5VpH2SHzTys4iyYR60JiGgEnnYrwntiDwOUg6UaOW4r44sn05T6sWMTOL5hIPUqxCAtVcbFHo4/wbDcumg/fvetdmaFDRIrEIRvVGNoUKpaH/VjRuDLo7y39svL564Zo/E4+QMaLlgUqkoqpUWgLLvrouK+F9jV38JizUTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com (2603:10a6:20b:107::20)
 by AM0PR04MB164874.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 13:02:19 +0000
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6]) by AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 13:02:19 +0000
Date: Fri, 11 Dec 2026 15:02:16 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <axv0MNGq94WVHEEb@lxl00025.wbi.nxp.com>
References: <20261211095706.3622640-1-vjardin@free.fr>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211095706.3622640-1-vjardin@free.fr>
X-ClientProxiedBy: AS4PR09CA0007.eurprd09.prod.outlook.com
 (2603:10a6:20b:5e0::8) To AM7PR04MB6902.eurprd04.prod.outlook.com
 (2603:10a6:20b:107::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR04MB6902:EE_|AM0PR04MB164874:EE_
X-MS-PublicTrafficType: Email
client-request-id: a092564f-fac1-4458-be53-23137a54ff54
request-id: 23bdd309-09a1-43fe-41bf-08df5786fcc8
X-MS-Office365-Filtering-Correlation-Id: 23bdd309-09a1-43fe-41bf-08df5786fcc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|19092799006|23010399003|1800799024|366016|376014|11063799006|18002099003|22082099003|56012099006|261026121527099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: iRpDSvRX207SgfBVJBudbxa4t4Id+I7MSSp9fH6q7CLR6taxgb45xCdpY+glZkF6vb/f4ob+f7sBWQtCDP8/HekY1oS/u+QQUkgRbAZQhQuDDlIcvQnCYARb/jagDFfC07hXW8qhpp+1b0SPMWSMjprCO/mhKOFU/YO73pLHvrJJLdXBueRiev/1nXXBjwBfcrpRiaT3xvpwRNQfFk4P0MdgxedUxgoTcxJTcto0SrnRXajrowLo/Zd9Cw49le2cax2FNgsc5Nig3oXr2nUtVMqHmVrBInPFpPhs9tNQVhD+iALQdJHzDk9tegyDzLWzxdqmlzYRAUgSnGWepC01xkCvIgMZJY/BeQU5Z/qDvogTov6ISE6OLdmr8rCt4GpuEWdhcsmb2wmY/L9d+2wAVew6c8CkSzeizKd6Qr/UzbqaU/zb4wlGDu/6efBy2/Zob63AjukoL8Pb1RXRXpCe/ZzdfmB6mGr5lzrl1mZbtlvN+vKvGwwpJhyCZeI519MLWIb2sR7spN0lJJ/dYy38FfKlNGEkKg+wkabZp1yqpCdfQBlLC11MapETE84RyAC/65HvONgs4eDu2/vqpeYpBg65zyYQPygYRI6WHkd88ld9VwGt/WSuyXJRpjY/ktfw6rZ1AcScptIH1h0C+/qgCefgTSzMN1tkbU/v+qxXG1vQNUthcr+4abKZtldCRvbqYp7gjE0pF5WbN4+Q4yv7yaxK+u9xisWs/xnyZ+sVqQY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(19092799006)(23010399003)(1800799024)(366016)(376014)(11063799006)(18002099003)(22082099003)(56012099006)(261026121527099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NUEJE9wLtXJRfkJCflz99VKvpQaGUZxxFXYTNcReA21TJP2ebRhRlfKwLiN5?=
 =?us-ascii?Q?ln2K5WplaWhuVEFVK32vcWeAtLlDExc/Mn5Ww0NqIsVGjF+Iau2jBWmy7L1k?=
 =?us-ascii?Q?dr/uGah0290js1fmLM0wykOWtA/xXbnBLilel2E2Pg+9PUoK1YSyaylibmq7?=
 =?us-ascii?Q?9pNhksm9UonfemxMmyKaYDtpkF74rOGVPRgtqCtOcchwrrDfmLtCiv+XgHJY?=
 =?us-ascii?Q?hT/zbYBfuTtlnCtqA02drrBVOyJnHY0PfzaL8Vi2sa2xWe25PNjpCT84MJYS?=
 =?us-ascii?Q?NbPaHg/jpbh9geuwqqvFDlgunWcWCC+w0ilHHcOIcNf3oyyB9RgGyz7DDJvu?=
 =?us-ascii?Q?D28UOeFRsg8KuXUgDDCefGFv95DWcVzmA3kewtLQ+D/vdXAF22lCQuQ+hfjp?=
 =?us-ascii?Q?/gPJB98qPrD5nTU6v2Up8VC5fKjZuLqUUxIY10ICODxkKWuNunRygVe8nhtb?=
 =?us-ascii?Q?9SaEII8apAdKBquEs0JwGg/E1JRRhmQq5U/T5g0bVp2GaHXrOUoYCRZmps0c?=
 =?us-ascii?Q?8XpBvfB2vUyI/JVas0JlG9cC0TL5zcwCEt+PlD/R+fyvPqGYQQBd9dErxspd?=
 =?us-ascii?Q?eSLhxzoWSYVrxoF1mNfp+tuAGAahX+/OKoFng729n3g6C4QSYEO8O7cghjBI?=
 =?us-ascii?Q?svzwaq5biTF2D4rzoOKrkmQG7XoWuWv6BF4yIYQyyHOfBIwIuqI0jzOkm9Cg?=
 =?us-ascii?Q?z5d0dcGgPRHfjL5IqqMVnRRflDCWRxaj8SnQHtQ/+j4xuItU2ZS5f7gxJcFv?=
 =?us-ascii?Q?+pBjXzI509+6POn6oSLiKZqHESEXDT5WQL4WW3BXQCgZiW9lkobaAHBkjz5G?=
 =?us-ascii?Q?TMDBLZ7RshR7HuJxyeoJLLnI7MHn2wP3KiwcZkhHTon+5ePhyRZLlo4I8iWV?=
 =?us-ascii?Q?xwsX+7TNS/bmrdfTGKpxiEsCCxIm/Iopt51EqlqRQjYhGh/Xlr1Sb5vfz47d?=
 =?us-ascii?Q?OqQihb4Ux3K+FAdGfUf4eh129PhBRtKXSACmCtC5qwFNBNCT1sLsEet/3NNc?=
 =?us-ascii?Q?qojWh27VmqVzVdbOpshevei24dExEvc7uMgubdQZwHZm7ReqdQZHqaKfsBI3?=
 =?us-ascii?Q?kmRQr+k2fxENzUNVgnRvv6lj4BWC39y7bBQLyQ+LjXznuIUdZZ+DP4636cZS?=
 =?us-ascii?Q?pz9/+EkdsgmBeeugK7jfn9Eu7ES8Z4ZehKKGOiVCGWB26JWsVwd9NxdH56KC?=
 =?us-ascii?Q?bdzxT0GsTRcidAas8umeGkXTCeXgXusYIiZG8H4u6XqeqOnYyanuOLuDp+zW?=
 =?us-ascii?Q?cPh5A5mTrKf+iyk1tgTPzGJOqpwWxvD9exVl/X465xLoc4yTU/skXbkbVgJl?=
 =?us-ascii?Q?5u54DQFishY4u5SVDxsn1oYXBG46R/A1UONOKd0EoRv4b8DmaAx5FkCt8ZSa?=
 =?us-ascii?Q?rTDIJB/xO3Rc5Gz9Z7b1EbzpSMAdz51se6TLMWe7QIUvnJlnxlKmwDP5IPj7?=
 =?us-ascii?Q?fvJPopFLvt4ME2v8LMBo3BBUNo0uJN30/7asMnIwDnBFK4s/aMZfl7zdfKXR?=
 =?us-ascii?Q?IVZGMCZ4lJF8NPv9yyY9r3HLkVo75gJneS6+Vo9CwCqEG0lJCiQwB0q1hrAH?=
 =?us-ascii?Q?f77BlJJy00VC0MPfbkkEJEfWdDIVMuVSramvkK1C34S4eG0s47rnTxnd9UOF?=
 =?us-ascii?Q?Cj3ozAH5M7ywVfuUqIaWiJN6qf+D8y0dfyXRl9UzDCQK6tTck2vTHAdtmQC2?=
 =?us-ascii?Q?CwAcsOtVqyIvTsn59H0DpV4jQFnI5DuvcQHoBDOh9qSux5EWcnNd+U360Gcu?=
 =?us-ascii?Q?BUB6zhYJW0K+wALBPtuFeiPaW7Xesye3aaLGebYcFjRr/thzs5V4cJNhfgUl?=
X-MS-Exchange-AntiSpam-MessageData-1: cxN/8rZe8f64655/Q7jroepEJEEaCryKbL0=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23bdd309-09a1-43fe-41bf-08df5786fcc8
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6902.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:02:19.2703 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0p7pqGW+etEvJQnYtxGRt2W3vDj8s+xaylPaNI/U+FYJjWpTMtlutBgRNveFyy7YyOJT2yVizHQ6YncvzuIphg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB164874
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:57:06AM +0100, Vincent Jardin wrote:
> U-Boot gets the node with the dts/upstream sync that carries them.

Who does this sync for LX2160A?
