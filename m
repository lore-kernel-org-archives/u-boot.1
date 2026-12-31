Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F6D606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 16:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J1J2eZOQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NU4pbRKc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8709F6071F;
	Thu, 31 Dec 2026 16:13:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YY_0KBaq61kK; Thu, 31 Dec 2026 16:13:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D6586606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733637;
	b=Fpvd+rls8BgWcfUWOBtjw7oo1OAEu+V3MaMQi9p9MTR49ejVqy8yooVy9sn+aCa3izYO
	 6IlubIUW4AX6+6wYGRQeLYuMgpFuNPkLHJx0NzT5yXs834hVSlO5VPYrxy6Ktz2PhvSZG
	 WoHZteHtYfRZzefapqBsrX0061i4zJmt+qVLuRxc+XoAmCxjBCCmo9FnXLWJkmt+i80Vj
	 7iZugQMpE3WypdO/gY6+PKZaE+Yf4st/XCyFRtPHAyNaCTdttpSL+1r71Wlzg63GdZgMu
	 ObKshHHIeHq70nM9wEOrwgzVxUrt84J+qrEN8iBxP9FF+WuHKE8bFZY5iNTdkvj0HSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733637;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=izJ9zh87wPwVcOsMyxntqg4UvtXUYEwGED1EbZ/gAAM=;
	b=PSxQ/1pHxHGtcKQUOV5zCnq9aZp8FBvQr+95F5q/GNTenqnVfdcdfyKPFYufo/Vik0YB
	 sHoJ3yo29CQd7sYHZf+/uey7Z6RRYEd+EXHpYmMCzucHmsFirT8cu3SHyz5kTXXiCwdrT
	 LWTViDl/id3Llm6woRwhomgdxoAUBG160nGCT4zlR6RsepXgHxrW3YMvBToBGkfzraQlw
	 E9gQ+sdEUFL6+z4d36qDxJ1uxa6s2HlkTxouWqOjVflMdBxR4Lb4NeaWCajpdGaBVMKBi
	 8XR0yaAoNLXGT7tkQer/JacYbUOmLFgMAEFNRPGb/t8CTmMpJZngHEdlC3CvCUXVvZQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798733637;
	bh=izJ9zh87wPwVcOsMyxntqg4UvtXUYEwGED1EbZ/gAAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J1J2eZOQN7ZVuHy24f8xebXzpn+Y/QU/gGFNn09krMQDGmXLZijuKtTGqAnXA4QDT
	 5xPiM3sNFo9JIfwqCdTVxg1NztF58PhreNrPs0rhnafXJjLaFQSYi/WTwZhTgPgqGp
	 S9Ei9XvZyZPsAUxskZGJyCUi1GlEw7fN202/gY4Cp7NqLNPc6fyuA955IyVyfOConU
	 IoN7PB5IWCbcAXH5ROhSh4v7QXSozorMSBM7lZ5K3+WNiy1CdFoC0/ZX1LLmlH48cH
	 +PLysQoW0INhaJfcV/o61MsI6l+BWF9h6RYHTjOyAYkZ1/fiRMA6dd2wadETgy4mlq
	 XWoXlMIc72txw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6586606EC;
	Thu, 31 Dec 2026 16:13:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B8A28106
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:13:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9DB9380BB0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:13:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PpyzpnpiKF95 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 16:13:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 061AD80BAA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com;
 envelope-from=alan.tseng.cs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=NU4pbRKc
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 061AD80BAA
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:13:54 +0000 (UTC)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f7607efdb3so72288095ad.3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 08:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798733634; x=1799338434;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=izJ9zh87wPwVcOsMyxntqg4UvtXUYEwGED1EbZ/gAAM=;
 b=NU4pbRKcvfTirrfoSoM9FZgcQkNKuFpXFtUD1gNCLZdt42tX0YUPA8abXW3iIgk9++
 jF4bIWY8/eMM5cUFKqPHF9RbFBf+sLqy4HijY7MnORuCqFBePqcI8MSUFTVtHzwzrOmi
 2a2+u2IdjCyyqn7bnRqN0Z+/EC7H8exjq+lmWEx3eBlOhWkJ45ibKWELYv7v3SC2xfaQ
 1sbqzPuwys6oq4e3wVnpY/KLM5DsanTYhNGzb3wpqPlpjSiYZD/N8gM/xFoRgZIPLed2
 VlRp395RpEEDQ60+IXcY8JaFGpSraQOUjuSvk3lT6ed5TXoFs64t++ctBCmrDecDWmdm
 Cr1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798733634; x=1799338434;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=izJ9zh87wPwVcOsMyxntqg4UvtXUYEwGED1EbZ/gAAM=;
 b=Vz6XW3VB4b4HoqGCQK2erNaLh4Fr9YElMvtqi1CWNqeO7wRIWwosHqSoIHZD7/tCms
 t1PBkXQqnRCsAHsfcmC2dAZo+kuNl18pWXZwrUyg3Ad8IRfDDVtUOBaEVeIGUDC1ZR/8
 GUPf2RzUMEDgPqK1Elqjvn18ku8GU0ZivWQIfsuIohZt1QC0SLvMLkGzG1k7/3ufsZUe
 6GhQRBxCZ1Yw63DjG0YBdRkV4tlY8KwsrmRxRi2pbqdzm6FJ45XInyzqeV3I+buNKMQX
 2GhS2NP9SVRa26Eh/tp8Box9q7TUlphLGy5/fYf1v62byKkxTkl7vtkdtnS8WRwSs/p8
 frXQ==
X-Gm-Message-State: AB4q+uGawowCOTGc3zpKZr66n73cLtca2Bxaqr0eQg44iRnRPAVYllrE
 UMoG5pdwplJaI4rOKO4X80X1GHRp58xvPGryTMgNdwsdudZ6W8SR7w2dOd9ygA==
X-Gm-Gg: AZFdTZdFMUvxw/Asecth63IcSmNN1gFWD2Pn/gjHoUq1UHFnBuKphRv26H6SKmonGR7
 Sn/C8sghscd9Ln/hrmgLi3VCbZiquaKiu03lHOXg8RCdwE1at3OaxcHQzYcGzDsK6lcsqDLSzYH
 u85DGskZT/4HeoUfpnVAYF1YkXP59T0kb4ydbSygbu5NGvoa8xgRp3QUkqplAjRRruwutqtquTG
 fwF+VhIK3VTem548pQ4eR8ahHtRtBmR6ixBiSfRVRIMF7HosFhKg91Ag+mVNnR9wGz9OVsDSll4
 Wr2IFnyD6HOW9FYTSTx0s7L6cXn1MvgRoYB7rkMkUF0l8mBUsnhIA60FdwHftPQMaBkQQlanz7Z
 cOPbaXs0o+lOBfZ7K4WmplySJKYOQg6HbWOMDMpxGPYiR4kZHuToIaTQyHhwKvHhif15teXETrp
 W8PzzHOLGnfQPAf85DaeZutgr9okxMbBLdCC+11POKCwktVe46S9eg+rkSnsEERr1K7S6SlaZcN
 r8zrRu3arTsqJyWHypDX5Ee9qkSLs9fuKREthwxfZYRGTy8dc0YXXVwd+M51OvMoYeL752mjBiv
 ZrYfM6wP2L05m8dLuuwXGFMk0QwrKFHGuJjsrFdcNm/N7t/lg393FlWG/QXHBREhxhgF+Mqw7sv
 lhE9L3j1Z4IpzBX2FokUdDMDDIaS7hACTQjksIZyPhXOh/RqXcVuTrHv30mfE7Pjt87REDaZylM
 oUkYhBfKwtujkzXnjJhVuWBErNg57EYQ==
X-Received: by 2002:a17:902:ccc2:b0:2f7:2a25:633a with SMTP id
 d9443c01a7336-2f77239dd97mr220661115ad.60.1798733634026; 
 Thu, 31 Dec 2026 08:13:54 -0800 (PST)
Received: from alanhc-14700.tailb22ec2.ts.net
 (180-177-138-120.dynamic.kbronet.com.tw. [180.177.138.120])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f72aa4b2aesm231294175ad.36.2026.12.31.08.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 08:13:53 -0800 (PST)
From: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: Zixian Zeng <sycamoremoon376@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Yixun Lan <dlan@kernel.org>, Eric Chung <eric.chung@riscstar.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: [PATCH v5 1/2] net: spacemit: k1: add Ethernet MAC driver
Date: Fri,  1 Jan 2027 00:13:49 +0800
Message-ID: <20261231161349.2883024-1-alan.tseng.cs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-b4-k1-emac-v5-1-3c0fd2718feb@gmail.com>
References: <20261219-b4-k1-emac-v5-0-3c0fd2718feb@gmail.com>
 <20261219-b4-k1-emac-v5-1-3c0fd2718feb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026, Zixian Zeng wrote:
> Add Ethernet MAC driver support for the SpacemiT K1 SoC. The driver
> supports RGMII and RMII interfaces, synchronous transmission, and exposes
> the integrated MDIO controller through the MDIO uclass.

Hi Zixian,

Tested on a 4 GiB Milk-V Jupiter (two RTL8211F PHYs), with this series
applied on top of u-boot-spacemit for-next (cd818eeb322).

On both ports, at both 100 and 1000 Mbps:
- dhcp and ping work
- repeated 50 MiB TFTP downloads complete, and every CRC32 I checked
  matches (about 12 MiB/s at 1000 Mbps, 5.7 MiB/s at 100 Mbps)

With the eth0 cable unplugged, ping times out after 4 seconds and eth1
still works. eth0 works again after plugging the cable back in.

One of the ten 1000 Mbps downloads on eth0 ran at half speed. The data
was correct, and I could not reproduce it, so it may not be the driver.

Tested-by: Hung-Chun Tseng <alan.tseng.cs@gmail.com> # Milk-V Jupiter

Thanks,
Hung-Chun
