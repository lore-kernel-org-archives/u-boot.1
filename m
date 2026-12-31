Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB24606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 16:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K1DgN5Ie;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TpU3lCcl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 37FE940623;
	Thu, 31 Dec 2026 16:14:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ThcI1mab1ZwH; Thu, 31 Dec 2026 16:14:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 654CB405F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798733641;
	b=UCj6q9deun46eI7r1M48DrQjCXOj8WUX2s3gVPeCAtV3vRtiQzijZBKrECV2mXQiNnAS
	 HFpSevtYsm+1vdanPQlEqVG0pTWcsPu9Gmfy67NmGrZzdcGGH0ndqxC37ein1IVrWJKh8
	 kM6XzDop0U0dwqip77LoWDYJL3RI3+mozl7Cn/WlSQ9qx43G9B4XraQv85BMjVJcX3w6w
	 NUZQZuJh8LIBoFm2582CyPOC1f0Tgp/w+AVr+uoKb+RTum09uuzSEdWpG4Z7qG8DGnr9Z
	 smg465ICOx0jAhe7BDmZCAOVDPZJp7RSaiPlgOeBoqU0blTiXWTl9hhWK47dl5jkA6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798733641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wPso+8XRX/GLN0o9JnT/tJ8U/hHLzKpdvdnoFeqq8xc=;
	b=jlbdjZ0vsKo4yjiwsrd2PK10kqdyKiEf4K37oxOnVc7rnptrmVp3YTVmo5wC1URNoTK+
	 MyTUzsyHGC5ny0UeI5dwSTVj56ZalVDGQyFbyCR8dFo+1NE05KWdlFmYsSjHlK/uOoqLO
	 cmO7hQLlrxlfblRTZSnXWi8bRZdfA4lseA71ZhcneFvKtPgeKr5e5bvciVB6Qot0a15zG
	 E0MJ0g+qtxNLcS5+YO0olTdSmoM4yBx7PRUVz2bF7iLboxlUdqQ6nWrNt74NEM6JNir4f
	 mzSHo9AMYuG+BG8EpovlChLLxzE6osiyscuUrqWVmwIuOHWYV7+jdJyCwY19PiYF7sA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798733641;
	bh=wPso+8XRX/GLN0o9JnT/tJ8U/hHLzKpdvdnoFeqq8xc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K1DgN5IeKLU2OLLoSjjrDUkNzMuVoNbZXr2iQDNZHXZOvPMQFa5bQ1kvO2YtpXM/B
	 fsRCWn8n4Ile1Z6KgiB0bckrHr2heTP7CqTPdBcZE+39LtaqOZPlHEk6LDFYsdtlns
	 h/rqMQEzW9GQ6Tk61Hp231UD9BC63c3HPdNcufpFU4xnWP/+h2Q+c1e6C5Vc/ULXkE
	 G8zBzX8DtlHuanJ5SSDyWxftqTu3bLz1eGOw/K7pKxb2KATr9eRdTqPWRJzXBjZ3y1
	 gwn1zv96FAukasY8JSllGC1wqxlgdrUgenqg7znTfQl9ktMOKI4GLYCQeCH/MCmmnO
	 anzfCHCcs0WHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 654CB405F4;
	Thu, 31 Dec 2026 16:14:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A03423C4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:13:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 85A1C60707
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:13:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MbiVxt1hJS7A for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 16:13:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DF8666078F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com;
 envelope-from=alan.tseng.cs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=TpU3lCcl
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com
 [IPv6:2607:f8b0:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DF8666078F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 16:13:58 +0000 (UTC)
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f59f770a06so46738095ad.1
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 08:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798733638; x=1799338438;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wPso+8XRX/GLN0o9JnT/tJ8U/hHLzKpdvdnoFeqq8xc=;
 b=TpU3lCcldSKfUte7uqWp6lsA6rq0lHJ+rX3bduhuuMRSxkTaW//axkeXjK/gDE8Tur
 kvcGdgCcmV8RdpWTXSbYEezaZHCs9fF8xVjvfYxY74epldQqUSaKJvhkBuHw5jwT3LSu
 BtEjTnetyEVGDLNUl5TZ10qT8Q/KTeiLzVTR2dGMuiLwQ12/GhGMyfAqdNV9QcXUhzkV
 XmriktC4gF85ir9W0BTnbJ84NI2eVtxuB05h5zqUDnA3GJijXIBoJmUYVfI1lH4PW86g
 5HF5u+jk/0pEwbVouWebNW9iWjt2IXzdslyUQ5Dt3gqDln8JawaAq+lEa0q0wO5QSgUr
 1Chg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798733638; x=1799338438;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wPso+8XRX/GLN0o9JnT/tJ8U/hHLzKpdvdnoFeqq8xc=;
 b=EmlAXcDsQlqw77EhHD5YOvBPLH7qdxAwEVrDlD0Lae0Ik7Dl93ZVcWqLRJh88SQlVV
 JNF8MQ+klP7cduNBT20M8hfMF5OR5smt9/n+STn9qtjeBGvLi3+PULIegf/1G/P6PUcZ
 bArgic54RcP0rd3I9tErhlvXNgY1IfVvMT3yl9/J3yXFE6ClfiubWtbOnSbE+aUGW4pT
 4Fcqa5GiPMsM7ZxUAsjZpTCOn/kMHcdEz6GKquxuTELgw2h203JBRiVxnNTeZ0iEUpSv
 ywxnDFVt0pjcT+ZyhEQtqemHaWVgufwycV4gfYJl6t1WDwdiBNA4Owy5WnFtgbBujc0I
 W73g==
X-Gm-Message-State: AB4q+uG5V1jyj/0KkhXBtPKnapUtAiWN8Bqqy+DHU7I3hKrabUlCj/uY
 xMl8Vrh5fyw9QT0dMOS66uSBmwgUAyUjdiWasOKQitDhxU+K0kEUy8Er
X-Gm-Gg: AZFdTZeh4/tghiT7kT5gb3Ck2sPxcFG4zJKmqTinhTZbZGYSKN3XBpah4cZdc4w20uD
 IoVXJgRmO6kAbVFgixMJjMbVFtrUoY6ZeZzkqXkUsEMzRppSKTULr7Kw0I/a0zaZCq5srcQQ2sF
 71pFD/JPtBUeKJOtjnkiLHeI6vWxHgaqXRNnu84TvWLsvqv3Fud+CjC8ATkZgkbwdDpEBmh3awJ
 A8X515jvEUqqGLa91gWJCOfjTZqA92fJNWFhwkywW0P0SLOzf+Cu2YwYscvCy70cueWP4MOzd2Q
 Hu2uE6Ef+n+0QFBIRNDc55K3aOAjIWMDTl+Y5ZkUUw1Q0n/XIqtpituFJNlGvLks87/0vpP/5Ar
 f/sIR5rx4+t2E/Gr8hYV90o6111C4JFNAZzhztn3G7MqFrLYwOWeYFGBZaQBTi9WlUDI9Iq4qIo
 RClUYrSY00W3oCSj2BXghdrmPiWK2mhEQvm4+ZIMJJ6EjAyQ1Zne/2Za2vSzkdt8wQHOUkFAgGN
 XXurjZP32RKiXAlHvyt29GkoilasJGLSQHAFXsGrq5IwjeokR+2tPmGk9lqXTW0O08tKOlzG5tE
 HEKwfGafFlT1Gl+k2bhD9wD7CnZYh2Dpk+PsnnoWHwAKPS5oCYMIv4mr9FgOK0NslB7oQj5CWZe
 MXsH0BviILNgKSmCtH25VzEIKU1CUCvmf15kH/S2rIQHixVFqWIOhdNTcnFnlvVB1Rw/TGBj5V/
 qo+M98dGudsudhPnk8G/Qe/APBbsO2YQ==
X-Received: by 2002:a17:902:cece:b0:2e2:e0f8:e57c with SMTP id
 d9443c01a7336-2f7722707ddmr222559145ad.70.1798733637869; 
 Thu, 31 Dec 2026 08:13:57 -0800 (PST)
Received: from alanhc-14700.tailb22ec2.ts.net
 (180-177-138-120.dynamic.kbronet.com.tw. [180.177.138.120])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a51c09dsm254951095ad.59.2026.12.31.08.13.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 08:13:57 -0800 (PST)
From: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: Zixian Zeng <sycamoremoon376@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Yixun Lan <dlan@kernel.org>, Eric Chung <eric.chung@riscstar.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: [PATCH v5 2/2] configs: spacemit: k1: enable Ethernet support
Date: Fri,  1 Jan 2027 00:13:54 +0800
Message-ID: <20261231161354.2883110-1-alan.tseng.cs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-b4-k1-emac-v5-2-3c0fd2718feb@gmail.com>
References: <20261219-b4-k1-emac-v5-0-3c0fd2718feb@gmail.com>
 <20261219-b4-k1-emac-v5-2-3c0fd2718feb@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026, Zixian Zeng wrote:
> Enable the K1 Ethernet MAC, Realtek PHY driver, and network commands.
[...]
> +CONFIG_ID_EEPROM=y

Hi Zixian,

Could you mention this one in the commit message? It makes board_r call
mac_read_from_eeprom(), which sets ethaddr and eth1addr from the TLV
EEPROM. That works on my Jupiter.

It also has a side effect: the call is an INITCALL(), so U-Boot hangs
if the EEPROM cannot be read. A blank EEPROM looks fine, as
read_eeprom() falls back to empty contents. This is from reading the
code, I have not tested a failing EEPROM.

Not a blocker for me, but is the hang intended? Without the EEPROM the
board could still boot, just without a MAC address.

Thanks,
Hung-Chun
