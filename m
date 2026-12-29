Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA364606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZPreqNAi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPAx6mdB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 794B780D5E;
	Tue, 29 Dec 2026 14:25:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TKYiGTcSa9EF; Tue, 29 Dec 2026 14:25:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B679180CE0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554306;
	b=YtMKyj2wjD1FWBJkUu6YUpal+h0lXktkb7Mfi4OJcg+e7WNowyilDcoNrwayggbgO0hP
	 9uWb94pZNbd1w2SGNeTcvXnqYtfsCyj5urvvskDuGxkBE+5l8I/UCgFXPMcpq/cKpytAM
	 cAGbE6G/mgV1PDeMbWnclVqHR5srp7PFP3lV8pKzIj+J+E7hcYcxI3Ur9jABHVYxjXreu
	 cIRkkWCByAtRtIQ9T0WOslZm/2dcR7Glw9lcbPADDi8rTuazHBvQcnGROcAXinen8zOmj
	 QUBct3Q1RBlPcAmJI1uIx4B6pGLwwsovhlC463xj39lWZrj0S411fSwh2w6AS6+X56A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554306;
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
	bh=kNDdptrsAezcS+UPq7SGEGWA9psh317Kbsei4L1Lr3g=;
	b=lnaCnZ9+sVarYNWGEtcqVivwAQsIqDsiNjR2hQTuD3ehIU9qEDF0EXsXKW0oL8N0cxa1
	 2g26T++54u5d4PVp2TbQbG4nQj+fFEOl+xVyh7ksVjSMV/cok6MAtgHWN/UFqIJfRQ04y
	 Mzbxptrkmmh2k0Y0+R+NckZkET0BAXDjklLPGV/F0qFvVvCD8SSLmS9ajrVOVQw5hv6Kx
	 fnM/3b4rjwu+c72z87rCTN9tFlgyGuwdpcYUzB8oNuXMrQf1UtE/GB83FFgoMcxqe1F9p
	 w4CZbrMnSPoagIZMDsJOudMQfR4VSLdGFib4N4MNrkOIVz9YFsPEbbEf2P50eONiW1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554306;
	bh=kNDdptrsAezcS+UPq7SGEGWA9psh317Kbsei4L1Lr3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZPreqNAiHB2dIF8mz6lPne4zCdhtL7cR8W6kUNTYx63RKjzKjGv9Q6RX4aWPp4Dab
	 2i0sZYewirp/iXWVn89EGOyITEd6ISHV5Q51sbB5M+FptazEBsHpzEPEOraanDRoJR
	 GfiKEiiz/KGtLJLBVvjkoUEUkQnow8VMkXyRtD+DMaIyZJ1rqrxY5R+ohHY7fo2jKP
	 a2kE2kJW0w9iLyeNPsJ4yPZ9TmOFHo6XNR/gTv7Efl5oZ2loMNgc1T/Vjh3w3s2+8o
	 eI3vvj8Ypp9l64SJggbuZK+cWAdQqgX3WQTJfzDi1gnIyAAs4fPsUVJlFenONt9cyu
	 EO8qSCHe4uzWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B679180CE0;
	Tue, 29 Dec 2026 14:25:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BC1CA1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:30:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A1D464008C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:30:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c93Jh7_FydTb for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 07:30:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E90D040087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com;
 envelope-from=linchengming884@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=HPAx6mdB
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com
 [IPv6:2607:f8b0:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E90D040087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:30:48 +0000 (UTC)
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8f262056765so2919188b3a.0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 23:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798529448; x=1799134248;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kNDdptrsAezcS+UPq7SGEGWA9psh317Kbsei4L1Lr3g=;
 b=HPAx6mdBxTKTRuPGuIVPF2QlrZ2V4w5Z+qVSuvaOLQvwI+QWLU5AB58W5Z2ihLaF+z
 iUdKu1j5t5JnCI3pNxYA4rJEJpwnDGfFZaVrh7Go3gDW+tarFdbozAMPXgz9ukmEyU4R
 0yPI3DQaW6YW75yO+KCPJ8J86fdywNoydrBBkMkxFo9zZMLme6qVhoZ2Xg3Pu6VaN4e5
 ffZ3+rDTXpny2jplTel+g7A1KtM1pd6BTEXZgCLyJNmnLF1igO5780hbT8exQujFm8co
 Fw82nJ2uTkmCEuQnxl6Ki5prR13njy7IckLKSQP0n4x1R05j9TD294MC2E4Jul401pbd
 p+Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798529448; x=1799134248;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kNDdptrsAezcS+UPq7SGEGWA9psh317Kbsei4L1Lr3g=;
 b=0b9K50zDRs/vUyapLTQQ503lxdKUM2hhJj5aHSSjIuE2MBTloEOLd6Arxxc3acShdW
 XRhwMnJGnGJMBWNvXMUi+UNB9sU1/TmHlXirFrZF73E1gHE2mFq2qm+tbM+YsiuPMVbq
 gmGyeGtMW2obU7pDpj6wRLGLY/JDMJfI0n7vQZtKUjBfPr4BulDSVUfrvtKuBdbahHfZ
 tIFRcIoG5NIQtn9ODXQwA+DeuXKJjdJJtPM6VmMBmbZ0WBN0kp1XTqrCDbDJnUfj+w//
 CILqzWUrIwljeNxq3+SKLSCGq+eziKT35qCf9eCEujOfLzJ5gRLKTOBSKU4LXvr2gCG0
 Wc2A==
X-Forwarded-Encrypted: i=1;
 AL+hErEpSzVi1acaoFh5okaqBZC9DCnVtEMs8n3V0kDIL9HzTcip+3oAxj3YKGEVaLQUseZ12YOxFHg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG5WaEfkaIslrxxctv487v9jdoDSgRdScncgHrf9oahLq/NCxI7
 Kz8xjOvr4/RosL4F+aFZP0zSPmt42K73qDq7AaRMztNIRGu3D24yn/0R
X-Gm-Gg: AZFdTZcccAIIr/K5wYNthtM5jUFoSYjGc9ANXc5lSvkzUVnoz1TJGg3Qaq76dZ8cg22
 XyK5me/UgVbkh2L2zA65eU2z1BfLPcJgHwQATD1KQnuU2UrZCaa5HoEh/waehL+OByh32GemOcU
 S0TpUF+l8LmsfCTlcmw1gDZc+4Zpb49F0NKOjGjSJhCdCJUbuaNeEVfOmz0WINyQXgb6AsyBlpD
 ticzsCWrlbyq3Tam13q3bGZxENkWJIerZC95M6MmN7bptuWtmTvh8nmoFexJaVqIjGGRZnEssA3
 JmtoMZLIBxKruek7F5qzRO9HwTsurg9DrBGYOrYylAZrk0uwT1rRHEL2bHETcmi7bIM1K2uLQk4
 JqD5PIbnxGa4NDZLGYc4qIJrgLZCBvy7Qp5ylwGJLugxH8ly9f+vEC1g/n7qf7OBidWWt4CKX2B
 APKUwaFT9XMT4epAOAGIGw0ctpzSIu3jYlomiKiEgorBVD5AN/5s9ZvawwLADqR8SBjvbzVTdD+
 Bgnc7Z7RRG23nxHb83BuZna4n+alouTY9CEYHOY+IfjIjUcQH4WS286rKMvlyGKatoml8TgZsKE
 4jou4vr+NHRMht7dgXBKgEiSHPyK2kmjBe80BwGeuxh5/sfvdSq/V0pkbKBdbCE9T41DGak=
X-Received: by 2002:a17:90a:d443:b0:3bc:78ba:c891 with SMTP id
 98e67ed59e1d1-3bc78ca215fmr5315750a91.21.1798529447670; 
 Mon, 28 Dec 2026 23:30:47 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbbae813c7sm38381179a91.8.2026.12.28.23.30.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 23:30:47 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
 by twhmp6px (Postfix) with ESMTPS id BDF37413607B;
 Tue, 29 Dec 2026 15:30:44 +0800 (CST)
To: Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Tudor Ambarus <Tudor.Ambarus@microchip.com>,
 Cyrille Pitchen <Cyrille.Pitchen@microchip.com>,
 =?UTF-8?q?Miqu=C3=A8l=20Raynal?= <miquel.raynal@bootlin.com>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>
Subject: Re: [PATCH 0/5] mtd: spi-nor: add generic flash support
Date: Tue, 29 Dec 2026 15:30:06 +0800
Message-Id: <20261229073006.2683471-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bastien,

On 12/2/26 4:57 PM, Bastien Curutchet wrote:
> Add a "generic flash" to be used as a fallback when the JEDEC ID isn't
> recognized. The initialization then relies only on the SFDP parsing.

Thanks for this work. I tested the series on top of next (76e22b74997)
with a Macronix MX25UW25345G (32 MiB, octal), after removing its entry
from the ID table. It is detected as spi-nor-generic with the right
size, and erase, write and read work both at offset 0 and above 16 MiB.

Tested-by: Cheng Ming Lin <chengminglin@mxic.com.tw>

I also have a small series on top of yours that lets U-Boot pick
8D-8D-8D from the SFDP tables, including for a generic flash. I will
send it separately and Cc you.

Best regards,
Cheng Ming
