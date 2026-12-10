Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587DF606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XuLppfGj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCCydhX3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07C598209B;
	Thu, 10 Dec 2026 23:09:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MtDQAnVKff4J; Thu, 10 Dec 2026 23:09:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A3FE8209C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944194;
	b=kIvgSNicZpwCt1hqaGu/58cgKNypbz/ahYZvJyOESCmddqWmhCeR1+FUhhHo0/DJQ2nq
	 MrxyU7kpGiYrpXJH3RmCQlPWetsuEXOFs2lJrS+k7F87jjWfr21QVFIFo/9e/9X+70Gtp
	 pr9PL0xOQfjM38ugsfelZ8rJG3LwpELNXi55Il7KRX0+ZSyL8y+d4NVHpkJPyzJHwLJLo
	 v8EPjSH782V6mVpiDNkH4cA1TzgxkvUGL4MZxgILOAnggMuhbvDeUzpdYhHNBhcLXlsyX
	 Zi4Z/3CgnQ1n5nrbgNW8bZkyjdifojG18V3+SrOM5wgz8kpk1kLUuHvvKxhSel5eyMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944194;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GG8MRFwm/y9KZzMlWRRKb7uW55EKslAlemKVITcye30=;
	b=K9tmnC2be0NWVGm5jes8U0SYxHUvqb0Wdq+Syv00XE+jR/tDr1JovI2TNqRRYfNp7nSz
	 CeZq/MvZvvLsphwVPnIdVGdEh7pZI7Y3e+/GZOijg55890YRjdzHqstgRmr6V9way1jLY
	 80EKDJt86ELXQilV1IEhie/uIdIlpe9HQLMNsmv6LTmfpQuQogxZIR0NdMVDL8VQokiRh
	 5WQv3kBAwr9xMJLr/Pxx2UU9kZyB/65SATKSv2sbkMpY5VbQmu3hLuFaXUsjObn7L1GLj
	 EXTZpqTtkOcabn623sdEcs9Dr7/t3znTqULAopuuuOJKIgeyCWpvbQurVsRDnso3JfQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCCydhX3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944194;
	bh=GG8MRFwm/y9KZzMlWRRKb7uW55EKslAlemKVITcye30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XuLppfGj9iuGs9062k1gLV6YMKNN8BXo8384IJo3yhQsfVCdWjcIaqUQ7h6/ZoZUH
	 nDLAPVISBGy2JVwr8OUlO9Whv3BTIpG1S4lFZATU3ufkkipGzH5VhNdBE2Ic8NbSQx
	 XxrF0GrDkzbkHENkG+AboMdDXujOlEjbeT21pzMr3iYz6j/KnA10rkQRTo6q9xdzqy
	 C2/uF9UbSqQqh2EM02TsIXGuSVSJ2+SH7k2cbP0VizEkbQNVuRkIDVqwq2gAAnosdb
	 o9jTh5dk4/cCOOGkLeO87GLlKYMRxJeIYwtFZN4tKa5JOLZVUp8apoyilGvIQ5ySQ5
	 2b8A6mcfg9lKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A3FE8209C;
	Thu, 10 Dec 2026 23:09:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A1B7778
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F41781FD5
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A9t9b7TvTnVV for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D0E618200F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oCCydhX3
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D0E618200F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:34 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-4d198f1a591so93912b6e.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944173; x=1797548973;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GG8MRFwm/y9KZzMlWRRKb7uW55EKslAlemKVITcye30=;
 b=oCCydhX3Mt56Dg2bD/CM7kQa//Sn+lWviBl8wQsxOZW+sGWEVB7PAavk6RB2/+jRgi
 d07mo7o7gSRYVdc6TnWJx8RBAcEh1xgQe7NUxUfvyCEGShk1wNWXE8vXkAmLeKmsRtXA
 QhQOjVdnkkCyBEqirCUx1g9/vH0jO1ME7kvsC7lr1ESw4qX47st+6zFqzsXpJ1X88R5v
 mLG413PIlcyZk0L6prCZcH6mlRVt9ypzoCqFAfBvEkPia8Jc7IpUgng9/htcYzcB+emP
 sFhAjGeSOBLrgywJ7Yw5BMcXs2INUvx7lYYq34m546z/eL5JXr3amiFmWoIwh7DMHcBG
 vjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944173; x=1797548973;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GG8MRFwm/y9KZzMlWRRKb7uW55EKslAlemKVITcye30=;
 b=LVHQkelS0KzXgzxeJupTl+yvGaQOJ3myFi0c641SR0ctSG8VQLWh8Cnr28RdIbRDbe
 JQiNtfnq7LgVghNkMQDxNofNuAkJHcqiiV/KVtjXQWMk2m4Mfc6EDEPzvujTw7apjDeq
 rm1SJUSizCuGdWJzHCBSKVQ0hgfRdTNJPfU39+zR2y3DNlPeFnMMruwiuBdy37BqQ35e
 lxfbt/9sRxXkz9D9HIvK9uNKLMtqQgAT9+SrRg6YqY+13auFUtbxdcfrqfwlzHB+cqzS
 GLEPj1lWRJ58vtciL5SAqrFk48/ubIpSNLVMpRTt2ccoVWL0fHDqiHcxnlUdKR3CBs6i
 jqHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHxKvGBQIq6bOY9ZRn3fcgpYyeEuCF34AYiZPnaXDrVZnXMgMQPmoZXAMw3uMFn0qbBPmLAnYk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9O0TbdZQj6bQ0H2Z67ISFo+WLgbRNGfcOf9VF5cL/f5an43W7w
 JNgTvFstyy5Tt7wKmSDDnkvXX+uRaANtTo3lccflouYWo9ZsaqzcrHt7
X-Gm-Gg: AZFdTZd/djDD94GwE+3cxnjxpIWAjFdzRi3T/BT+aPjzC1Yfs9eJNPvRyYfIr0101sb
 3RXEBkCgi246FbffNNbsz4QtGHJctZLAFgL+J5aOPPSG2nKYFtqdlv8p1PCATyG9L85gEiPj0tB
 C436E/YFiaV2Zj8SPIvZC1lauWp1Zh0RXDZps8dHJpKYy6uIjHqh/6V1+F4TCAirsa53JbajY69
 BjPjWh12QgLQzIJFJYv9LqZhpYgUcT1QAwzEZMlqouLW/b0o5zuyWe+mMgG7doMVRPb72RlLW7p
 Hj2kML8vyx4cRhB7nSmLeIj6kUYSs86TwxkwMUwEPx0DzbsPeV0jx5gUS/U6nBmbw2Owp2LjmOU
 3c3SCYPqBy735Zx8oFnsFqFG47FnOeijSJZ2A3v3XX7XgGpVhARlD1l8hGBeRnhmJGEkVaItFuV
 V2jvfahKvfvqeJS6NtrfojN4NXJYw9L6poSO+efe+6ea7Rn5iVbQ4qVeZQj3Melmm7fIhni6Yz2
 iyz/7UWSVrsfSkCGUXWRd4anlcHNlEwRizqLZ2Q9RVhH3lwgCBGD39vGsHihtJer0D/YCCApDR0
 GeZxdFY0wFOLhbx9NHVMjbw5Mnx+W/25KHgiIIBuZHc4d0VYwXFl6TtSsHtW8uyUHU2+UEqUBv0
 WaswsMz+YTB+PiephXjcG5whrBeQu9X66jZHB0bhC5McttMXpvguSPSaAxsIchNGn39Es2QCJCQ
 zYXDaIkxmTj6R262hWWS8aMA+KBHH23laIHOreffAcrlgHHkPHarq0WRA7im3Cix7wROx4utoLz
 lU=
X-Received: by 2002:a05:6808:1a29:b0:57f:5bae:3ca0 with SMTP id
 5614622812f47-57fc60dfd75mr957229b6e.21.1796944173569; 
 Thu, 10 Dec 2026 15:09:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:18 -0700
Subject: [PATCH v2 16/29] mtd: nand: sunxi: expose only protected bytes as
 free OOB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-16-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the hardware ECC layout, Linux offers only metadata covered by BCH
through AUTO_OOB. U-Boot also offers the unprotected tail. An application
can therefore write metadata that Linux cannot retrieve through the
same interface, or count on protection the controller does not provide.

Keep the protected sections in their existing positions. The extra tail
is still accessible by explicit offset or raw access; it is no longer
part of the automatically placed metadata.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index b6d6ded5ae3..fecc427ebf2 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1883,8 +1883,6 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	layout->eccbytes = ecc->bytes * nsectors;
 	if (ecc->mode == NAND_ECC_HW_SYNDROME)
 		nfree = mtd->oobsize > layout->eccbytes;
-	else if (mtd->oobsize > layout->eccbytes + total_user_data_sz)
-		nfree++;
 
 	/* nand_scan_tail() also needs a zero-length terminating section. */
 	if (layout->eccbytes > ARRAY_SIZE(layout->eccpos) ||
@@ -1956,11 +1954,6 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 		off += ecc->bytes;
 	}
 
-	if (mtd->oobsize > off) {
-		layout->oobfree[nfree].offset = off;
-		layout->oobfree[nfree].length = mtd->oobsize - off;
-	}
-
 	return 0;
 }
 

-- 
2.53.0

