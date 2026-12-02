Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F510606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 03:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=guxHkr59;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=KZ/la8rF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 700376072E;
	Wed,  2 Dec 2026 03:25:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xd1v55fe1alN; Wed,  2 Dec 2026 03:25:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7481D60779
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796181903;
	b=F6z/UWG/L1k47sXFV0OBOouS9Kk0Rz5GI5VkQ908SPaWV2Yks6+mQ4mJwFrr8T/Cz5TM
	 x1vREMkSCftF0V74DG0mT4LLIjBX6GAIxYHt6z3obCe8lqFpreHvcBil3QE6V4dxZwj4H
	 JnsoYsBQMJD/5T8FtqPRd74fHdvVohY2ab0L1N/760GGqBPawATATu4ioFL7yN8M3CPk1
	 r1yIZ1TPV/bPzEvy4p76F30Wrh7Xh48UXU6NZNDRC1f+2RYWJ4QODlPQJvff2s7AR+lTa
	 uPaRVbJjJ9CyyLfNv67O25xEBqER4fViSfezgPbYnSRY/iWCMe0L4DFiAHUp1dHEI4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181903;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g4OwReWo5bfj/ZE1j8Lhcat3NbjAb2gMAVdzrFEYLys=;
	b=ALwyKgSGaKnqyp1/Fk62hqabeUfh9195SjCZlzWes7VxYijhxwhVkqQHmfbkKn4l+cE2
	 wY/6JaFJcCH/oCrm+qnU1OKP+tHtVOgYY/tBIs4aR+2edRkhQilFFWdbpxU0xEg9uyXWQ
	 aQ+fPmjFaBUeWzROoQdMjEmGlAUwzxHj7fZpNNFHYqQAf6PX9zhn56VGYPEokQh8TZqk3
	 tS8dQok8pgd7DEULAH+PPKKGhxmujzjO0tCP0GOS6QCbQbZeAmvvyLlrBTLzZ9PeV2Z4J
	 8L7JdRre4yqE4rKDILApY95iCAVvHQqMfpJ61c1JcGC7vPd/vVsrHdHTeZt14C4sV8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796181903;
	bh=g4OwReWo5bfj/ZE1j8Lhcat3NbjAb2gMAVdzrFEYLys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=guxHkr590eBUjxziV4drJsAhpA9seSjBxqeZguRZGBvsQV8wT7EL4JO/wNUxgCz2z
	 eyFw/fZt/EeGAfswLeIk8Lgf6/1hDQaJAFxW3B9+7lRcbwNLK5ahPVqSJOW8Ap4oyN
	 +Qf1MTRTjgbQPMiMD7c4YAN++2+WM1cyn9SSUDXyGNYSmW0JnxmaggerWbSXT1A1Ft
	 nsXA+I8cCXj9/ijF4NwWY64fV6iT04V8Dzs88/LaGxCmNimAItLvpASzzqqMezY6Uc
	 EhEu0Ph7m26WYPBC1T757K27xxn6gcnwdEGs4iaOl7OCZB5/kwaii4QLZama4nugb8
	 AlHdwhYy5AsKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7481D60779;
	Wed,  2 Dec 2026 03:25:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 32DEF427
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 248C780FAA
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z65HtPXXbxdv for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 03:24:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5B54B80FA7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=KZ/la8rF
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5B54B80FA7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g4OwReWo5bfj/ZE1j8Lhcat3NbjAb2gMAVdzrFEYLys=;
 b=KZ/la8rFfXohJGQ56vBc10Z1xcZaG0UgX1x6zklbNNc8wy3qWUq7Eisnud6idTYUS3Ukd9XsxFMRn8ePirFBpXCvY8I+JORFQz/ZRSuAniWvHtZKmybugBxPTrzt3H9JyjVuuNN+C8FA89DacTQc4f1jIUc4aJIxcsTtATFCSlDaBtBdQUrsrBhHlwrDEoHm6XOvLBaqgUWsOeIbBVwvgAWyHWGukZxyPdPrlM1xy7SPyvJUKrSkKZor6YgnpHdyBy/xaQSQq6O0+4s4qEolu5FuMwaADgOrVAQqE/Nz1q1UVn+hhDDmQyKqdrRYPFE+osk6mEZeDFsiKX2S7KoXeA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by IA3PR03MB8022.namprd03.prod.outlook.com (2603:10b6:208:508::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:24:54 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 03:24:54 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH 2/2] MAINTAINERS: agilex-socdk: drop departed maintainers
Date: Wed,  2 Dec 2026 11:24:34 +0800
Message-ID: <20261202032434.9535-3-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202032434.9535-1-alif.zakuan.yuslaimi@altera.com>
References: <20261202032434.9535-1-alif.zakuan.yuslaimi@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0161.namprd03.prod.outlook.com
 (2603:10b6:a03:338::16) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|IA3PR03MB8022:EE_
X-MS-Office365-Filtering-Correlation-Id: 941d0cfa-c8e5-4932-a984-08df5023d4f1
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261009223027099003|55112099003|11063799006;
X-Microsoft-Antispam-Message-Info: CFxiBnpUGeXLQRWGUJtT37DoEw30BtO69mgjR0PnQFT7IUVe+FY6O1yFtKC4WLhtsxkGOQzsQmsS1D86YBnpfScoaW6zeELSGvvnEbXjxkd5fwy76yIbvuGy9ciyG/3ibOOMbR5D7A27inmKwuciUqR461rEhzO2cNQWPaDzo6g+xfZaF+fqHShrIQlyyWPzINWkUONUe+wfQq2koy32xaolDt5+H398NGcCyojdMexgXjRJMtyg+/V6bgOuTHdEYY/d8xxxU38crjqqt9YE33lUJgWArcDAzfoOV6UtvEDjhjc0tB8BJNDzCex1iB6ZPG2Sk/K9e+TZyuhoDbWdqsE9ULRs3nyrOPPtkVjrQmCEGrkJiAv70WmgJ8WYm1QO3FQq1sZTISunIQNpHP7GUquxXtnXog83ZzQx0OoKcL+3Q2WSdQqB7z+vrKchJAfl9Po9bxv9NK9TldMhMMlmdm+nMCFrBrchacJNICE4KX6AgW8LcJJsPRiqzQSvWc6UznM6OMYX0+TJQK12h7Fz6KkSlnOFI0syAcIR4vjsN+CFi58rilbOYQfxXTD//4UKtPhuMki+tppjcJFeDPSzciWSvAV2CVhP/wwieypvryz4hHylZfak7jftgdk9fncSJy62lbCNVeRNsBmntjwEOwRGSSRfsMhMGu75kZ12avs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261009223027099003)(55112099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GkSpOXu9lfjIpjUtrJsw/h/qW5WvvKgM4yLtICByAHj1SpoTQZfQqdandD/5?=
 =?us-ascii?Q?HUjO5cpUgrdguOripc15Sao6tF1FwE8lDgWEnso3ADF1+ZXTN6ECoI9wgNU5?=
 =?us-ascii?Q?buxrQ1+TtypOkd1qnNbnT3dbYwktgzYC2RHtX7IWQlCmdx6wsuZul4JC1wI0?=
 =?us-ascii?Q?CCzRzde2Z5hfNkcITtPPVb5bz2/IA/fUGPWG7PmlpgZAQNMvF8YMA79Bl2uO?=
 =?us-ascii?Q?76vjS0OHf6FrI0XIUdIjEQLiNGAMUDlVbF+hU8CQZCSFTJ82uzV7HV/i557R?=
 =?us-ascii?Q?HvX395Jk6F/6nL870C17RrQsQ07aHymrjwy7DfOy5QGDrcVvFmkcO2Ws/IhQ?=
 =?us-ascii?Q?SLqT22+LcClYS4SggQFJ78VkvS2l3dDUrZWCfYm4ry/sQKUXhPplQ2oCpZ3t?=
 =?us-ascii?Q?MhXuoV0LuyVpPSCf3aqsIeCzO6lVP98kI+a1//Ny4ZHXLvaK3hTtS8DUG4pQ?=
 =?us-ascii?Q?CD9FmsE6wwAWemw6qRwLCqhmSbmuJmwx2hODQdAO3htqajDe6saNLjk5r/lL?=
 =?us-ascii?Q?abh8QnMswFBr1+VCklfO6F/HtKOBLkfs89fPSQpu7AHChhq8Rm6umSYkXsRW?=
 =?us-ascii?Q?IlRvOxllkX20C3HIfysDp0lxLNCObmZ9RgRmio+6R0Ou54dtM1oM/QlRYeWK?=
 =?us-ascii?Q?JdAAfOrHc4w7vKm/7cj6i7eXiOAOnRnBwmHjrBPJnB2H7G4WdQaiE/kfNE5X?=
 =?us-ascii?Q?p+OdWvEr0/5ho/VOl2h5w5lLsrEA/fSDP+T0+fWqaohR9k33QlEnAPHPQWc1?=
 =?us-ascii?Q?zaQK//YAICspGiMJPP2UFEk5nHSb4o9Z88DZ0xW3a4oVymC4HCw9xCw7XDDn?=
 =?us-ascii?Q?1TDQYXNXbmI4v4q44ECIeipxKW8m0dOcuUKMtZnLeZcp53AZ6rembvW5A1lF?=
 =?us-ascii?Q?fTxBOTiUjyl2DExMm9RI69OvCFEGNihwsdA7ykIt+Kp7WE56jfhhtmI94Rom?=
 =?us-ascii?Q?SiEsSbl3CYlFTf+TtcR6PaWtiBhJLQ/dpg5RJR//turViwSgr2Urxl0UW23Z?=
 =?us-ascii?Q?436CQhD/65NVExoHcoB8JGqqpv4Z7ugxORfAXQy78o39iSrj0sH59TdQsC+Y?=
 =?us-ascii?Q?fgv6Bz3pZ2UQqSclmJLh4uebwwUJIzEXwc79jsnazELgq4vaDKtpPV7epclX?=
 =?us-ascii?Q?TpUFKm49ZcCUJz7vkRXz/a+6IjbxJ9WZUd1Bk9DZWGa5VoFmNRa+Qg8JHMqt?=
 =?us-ascii?Q?/1LWEvQMyzfuiztLcocg3MRX7BpudvbKDFljsTHGjUY2XTsnCFI21dM7anDv?=
 =?us-ascii?Q?IYsK1zpslipGJTgKQ8Pq+sIkC8dI7AhJ1mMfDn08WlW8pcInEncM/pfR5gtd?=
 =?us-ascii?Q?sGpsIk5BWXeqjxGZNSkblz0D6096H/H7cYoLkDJ3pu+PKdepdUNWr3u2zutx?=
 =?us-ascii?Q?awxEBitnrXxltweJFmeakNWhxegx6Q2eAkzWjCPyts0xdsFpnWnu1Ms0O18U?=
 =?us-ascii?Q?Ylz4es6ytVJ2+v3AXkjfAKcbzZojc3OpOFZPLym0e0hV0ZwH43SJqmnEC7xF?=
 =?us-ascii?Q?Iy1mFziO1m8vjQx8AQdgh7IRr4I6uyADkWb3/LaNHUnPMwX1F9Ehxe6M3alI?=
 =?us-ascii?Q?GoGZM9gf6eZEQRkuQPf1megY6y+CC9STpSMvtcHn027ZB1i1G06klRxB4BfV?=
 =?us-ascii?Q?lKQVyHMpFDPFigcS4hQubL3mm/80j4TeyD8wba8JaZk/SXmSHc+MkAi6B2l/?=
 =?us-ascii?Q?fO8tLOzXHjBRsOgsVP25pGEiMfbWK/IO/5UG/Su3kxiCJ6HhPpgtzB5rkIRN?=
 =?us-ascii?Q?FMn8aIqi7Sq+XM17FBcWBr2fMEM60JM=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 941d0cfa-c8e5-4932-a984-08df5023d4f1
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:24:54.0703 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KH645rILUSlu82IZOC6htRmW6GmHqmpTBMe5wvc0fyg0YjHONxmO6eLxjvlKXNQQ4eSzIJCReXmCgDqfw8gqHumduPkfwa2sYoTwKegrsB8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB8022
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Ley Foon Tan, Chee Hong Ang, and Siew Chin Lim have left the
company and these email addresses are no longer valid.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---
 board/intel/agilex-socdk/MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/board/intel/agilex-socdk/MAINTAINERS b/board/intel/agilex-socdk/MAINTAINERS
index 6446f4d3db9..fc41b84154a 100644
--- a/board/intel/agilex-socdk/MAINTAINERS
+++ b/board/intel/agilex-socdk/MAINTAINERS
@@ -1,6 +1,4 @@
 SOCFPGA BOARD
-M:	Ley Foon Tan <ley.foon.tan@intel.com>
-M:	Chee Hong Ang <chee.hong.ang@intel.com>
 M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 S:	Maintained
 F:	board/intel/agilex-socdk/
@@ -8,7 +6,6 @@ F:	include/configs/socfpga_agilex_socdk.h
 F:	configs/socfpga_agilex_defconfig
 
 SOCFPGA BOARD WITH VAB
-M:	Siew Chin Lim <elly.siew.chin.lim@intel.com>
 M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 S:	Maintained
 F:	configs/socfpga_agilex_vab_defconfig
-- 
2.43.7

