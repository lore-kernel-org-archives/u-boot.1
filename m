Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD3C606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HBau9ESq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2DYI4AW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8738180B83;
	Wed, 30 Dec 2026 13:48:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GC8MAS9mrkbo; Wed, 30 Dec 2026 13:48:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C0F5380B53
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638520;
	b=LU/jJ+FnlIUy9fZh728Y9hhr+EmCGBQC/N338+XgIzo/kGLadPfLM8Rwl2LJ808nQv6d
	 vLWj24w/Te1WN/KzqvRlqyUk9j2iGs6yRhSoNThLxBgmo4IJneR3ksXwDRrlymlJKIVGc
	 NMELFMLWuRsN6cZ3CekpRR5apOB/jD5CP0OMyQtCHGqV+as49wbW+2f/mRu7k9t6M1YGq
	 B8/zRViHwi7oTRqIe0hE1HkA29jA1Y5f1v962uR1OhEQ7kyZ69ABXejSmdsEqvlW3SHKg
	 o9IePJuIHXIxNXMsGNp+Y6xaMnFq83+LqcsAxWkG9dvYxRCyul3JU4pvtjlTMPPmONw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638520;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PJ5iosZbXuCQNLvDFkSNKoP300ZdtyYHr/tZll7nQUA=;
	b=ijAAUMbRE/zEPmwb4wlt6E/2zZJQLwNPMgT8fWhx0gKpzPDtgcFMfZ5j+65CmP9yhqRo
	 NgnQqnkiGzHC6luYCK81iPhxZXuGeJ9i932FBoMeI+J5EkxuPtI3JQrcPkg3Zf5iWwhuO
	 4M/C01qO3ceJqxbZ81x3UaMqnb4dkUwiLWPnenr6oWxbwHQCwFsmsSDX/bgYcyu8oGhWi
	 Y4AFFlSdxKCMFQKBohVXLNyZfMLRNn4HJcwz2IhQE3demj2zWoCUM2q8NnfiqXpJ1XAVF
	 qd5KBHoPqT30DIYhVKoKtV+9dmDiOGgtsIiHaPZ6JrfJe+/o/Yvw9wZ00VT8L1Yjbsw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2DYI4AW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638519;
	bh=PJ5iosZbXuCQNLvDFkSNKoP300ZdtyYHr/tZll7nQUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HBau9ESqv4I5FkVTIiXdwfWPegqe5uFgQ22ftdHuneB/V2lTOL5r53BvoJZyAGNB7
	 X54LT9JArml+luzlB7G/LlAp06CYvLvk6z32LmzdyCBd1FqUvsjVa4+ZnYEnRWNl+X
	 sdFHwwsYR79RpFsLyJEtm3q7HJqetq2gvq11FsNClTKs1VIXErX6g1Uow62S25aU+Z
	 998DtVYRXtzzTOBU6xuFvO5j6V2BRDU3+fijiIOYN22jEOJRZIx0yFQy3LJ2S9ii+h
	 tcZrHDb/9ty1nYrgYidIHtSQS+yqpXnLvHhxIP2bGNdWBc9nUwYkLsjXXvIMU6AooA
	 jSggzDbtQ6q3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C0F5380B53;
	Wed, 30 Dec 2026 13:48:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DE039106
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:37:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C3CD3807AD
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:37:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KyFCjiXR1yOT for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 05:37:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 22DC6807AA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com;
 envelope-from=linchengming884@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=s2DYI4AW
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 22DC6807AA
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:37:55 +0000 (UTC)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8f2da990424so691511b3a.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798609075; x=1799213875;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PJ5iosZbXuCQNLvDFkSNKoP300ZdtyYHr/tZll7nQUA=;
 b=s2DYI4AW7Z0Z8VfdJT9Gsm8SlZJ2lyYcPb4iq9gCG3nRjb3UZ0SAQ6ikaoahD6kJaw
 HXk1PDd95zk3xl+TztAXIDm7hSpilZkp4hoQlQYc84fuLaTxUru8Xg1shxixNHEO/Sm4
 f/DKuav9TnAtSuARI68JBdmWL419ZNHEeQ0kECa4qeJtJbVBG6ycW6oHqQle78mT2Nf2
 6NaKv5NxmIpiWjuW4HxyFRRWOKqKMgXN8MEtBsh3oMyNFCHOx9ydEwI8o3g0/tG9w9qu
 BAjdLJ3kYfl/J9ob9A4uzp/FawgjmzoqG5NK3puB/aZKnzaWdy27AX8y9O9GFYXApGM+
 xgTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798609075; x=1799213875;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PJ5iosZbXuCQNLvDFkSNKoP300ZdtyYHr/tZll7nQUA=;
 b=i5oqIa0u/ULuCM2XNujtN1n/P2lo7xn5YmpKVKD095bzQmwrri/xjoJdKiZCOgQGmP
 Hi5F9ANFo7ZBLn3B1T+hAspnfaWBSVxuO8b6evXdD3dOVvFiaXKMr/j/dWi+bAsIdFM2
 trDmT+nfcj3qIn8pKKhK2fssaVcNCoi0NVOwMzNcDGmDcn/r0JYYupJ8DUaJQV1rvO2C
 kUc6+Cp72duyCfDZsvvc+McZLRboI0Q0ra0PeabEyeTfU+g5B//6qUAz0LAxpI4JtRyw
 P/wI+Mw62s+u5j6uCc7MAaLs2P8hZZifYEh+a9HCO2IBWzGo8PQzioY+gIBsn+yblsth
 5fNw==
X-Forwarded-Encrypted: i=1;
 AL+hErFYpZvajkzFXDNUXagde3ePCl/azdar0aoPtfEHu5ZdJqpy2s1j0cBYOJ5igHqaqSOFohjblk0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHrCaLEtAPg8/2kWZ6vaK3D6mCWZB0x32TGcOZx5oYVZ6hfklrO
 4k4BylTeQjOzfrbH8AMxL+q+b4WRQiFWOCFGwnuHIO76N6Tk2TpXnxHM
X-Gm-Gg: AZFdTZfIv7o+69vncCzSR3/aplrXlKaxzJuLW+hGVvCF9Z47VQ003WtWnU8d3d1G587
 gfd5LFfLpSpmBnitG1bH6eS1eLwfeFC9SIJXJFmqFANPcYc6u9+afu+igYeOfjO97vmxNbJRtI3
 dB+z+OJiQcPp8ouaMAuReX5YJwcRB2M5X5BoWOVeVcGXjMczZqX2zK4akWdgkuFMY6Lpnuwa77l
 GZGv/aaryhZbg9eMRb8fCAqjhODe5BSTji0nsDM/kSFYRxi6keY5Dn061Xxqj858aOPh3ivBUMv
 3FaMA+VPAnb1Uy6hjBuDOnBSJkD1Wq5MvYM+HMg55YvwAQ16g8Q1rSfHsuW2SFGfN+jcoiCXi2X
 K2r5J7Mfz7h8NFq+TuvbZKBooqbcI3hVkmwf3vdBgWNmN4bvIzMFpzIFYhUUzCzem20Lr8X3z6t
 uIC5HiEMYDs4OHHO1GLJmPcrhdddoyaqhFV8dSqtiFu1dEVeVz/hIu1lVIlBv9+15ScvRefMMrz
 tt+QBqQVN3xi15jetB5TKmH5Tcw/xZcngU7YSftI0xEbSH8kIUf6379UWBPelEI0yPeCLX/MTvv
 UmOoNHcnVjuqymOFh58XmJDJEFZSSSfa4orNlpT7UCVpo2gYy/6qHGuh2uuEEjmUKQYCQZhvwOu
 5Lls4pXOdSC0Ialnl
X-Received: by 2002:a05:6a00:1701:b0:8e2:a5ee:b3a9 with SMTP id
 d2e1a72fcca58-8f274da86b0mr18268339b3a.11.1798609074661; 
 Tue, 29 Dec 2026 21:37:54 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628adf7sm24317706b3a.42.2026.12.29.21.37.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 21:37:54 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
 by twhmp6px (Postfix) with ESMTPS id DFF5B413607F;
 Wed, 30 Dec 2026 13:37:51 +0800 (CST)
To: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 =?UTF-8?q?Miqu=C3=A8l=20Raynal?= <miquel.raynal@bootlin.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>
Subject: Re: [PATCH 0/5] mtd: spi-nor: Pick 8D-8D-8D from the SFDP tables
Date: Wed, 30 Dec 2026 13:37:12 +0800
Message-Id: <20261230053712.2778085-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
References: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:30 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/29/26 4:12 PM, Cheng Ming Lin wrote:
> Linux also finds the flash after U-Boot used it in 8D-8D-8D, with
> CONFIG_SPI_FLASH_SOFT_RESET enabled.

I found a problem with this series when that option is disabled, which is
the default. spi_nor_remove() then doesn't reset the flash, so it is left
in 8D-8D-8D and can't be detected in 1S-1S-1S afterwards, for example by
Linux.

Flashes with SPI_NOR_OCTAL_DTR_READ already behave like this today. But
with this series it also affects a flash without the flag, which was used
in 1S-1S-1S and worked before.

In v2, a flash without the flag will only use 8D-8D-8D if U-Boot can
switch it back, that is if CONFIG_SPI_FLASH_SOFT_RESET is enabled and the
SFDP tables say that the flash supports the soft reset. Otherwise it stays
in 1S-1S-1S as before. Nothing changes for flashes with the flag.

Please don't apply v1. I will wait for comments on the rest before I
send v2.

Best regards,
Cheng Ming
