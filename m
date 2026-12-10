Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7D3606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 07:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hiCdQ4jc;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=j6HqlEaU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5060881EAF;
	Thu, 10 Dec 2026 07:39:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Krlv0mYye-oc; Thu, 10 Dec 2026 07:39:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 75F4D812EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796888374;
	b=DdKqOc1f6IDJwFdYQ5XTeF3ngCmm/fQ6s3ZiDwro/cYoXoFhGFKhpwgmKcpqysxdE0CX
	 UV+62Di5e5B+QWj8Ykz/ymztozUU8eAPjTBW2Ez6UKdwa+BbRpttaD7QhzkQsb6N5gBYJ
	 Gn7LjlJzFiK/3BhQY8UUOdEY1kgi/TeOziUAEN2bDsa0+8hnbvBqblcYBv1O575mMwuP1
	 rN5WagzZGMplLvoEtrkvHQSAw7zrGHCJjFswIjjQI7hvoeSRLzp6gOyDvzZpbxLk8Nx+i
	 Zn2LUfyNm5QBaKT2TyXcQYxJInJuCXwAj6Wao69J0cDcGFwUJHmunjboymZxWcj6ImQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796888374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wrQWhYiiZFhfgLoAPjbaZebjYSxpia6SDMvWXGnJc3o=;
	b=ed44hhq8NVf2nEJ9phY5gdPQUhGQPkl6QD8QJTD3ScDW4IrRIgUlfUj2qH5fX+MrOsNX
	 lwx6nyT4lcqdAx3MDScRx6rxmrxHSWt4U0VGQ7tGip+rPbdh3JtptpctadSqfuFmaPLLt
	 j7904MDm/PZqRZK7HySOV+MAgkYpZKhST6EmjfZMXR2ISa3XIVfOQm5TEZvLKvwTuJIY5
	 8eJn5IhY42Araiz7pp+rWKCUZ1AG5DXENp8CFew++cLsFZnjF4rViD5d4LlQxshTLKrO+
	 PPn69fUAu0S+Xki1xSyGlcaUyEeV5Ht8n3jy2489hb8Yppr3Y1smqyBlYmOBhsaPfug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796888374;
	bh=wrQWhYiiZFhfgLoAPjbaZebjYSxpia6SDMvWXGnJc3o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hiCdQ4jcrZnjlMYkwNc8cYDJcCTIbzhDD0Fw/uP52mqHhn9hiW5BtB8DN+9pPrKRO
	 DLSUQpyG3tpOUBDrWCL50z+COOwQN6eQ2kEvFgO2wphnXKSixn2Yaprv0cMM0gJV7N
	 9quTm1HYSpGrh1hPnReOUVq/ZbFQLPdvAyOgIcdGAwQrLhakjV8vNYaUyz6sltrPZV
	 y7jhUHgjuom/MtxvzUk2EydPwDG2lw+Ml4/YpmB0DnaNoavQK290Ip1A933P1Edcmi
	 +nWfdEh9AnaXxS5YaSxtgN7sB9XuCIb/Yvl/W1MiogWBCgxRRHKQqFNNyk6LsbbOR8
	 i7BucMsn1D5+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75F4D812EE;
	Thu, 10 Dec 2026 07:39:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A71E25E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:39:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F0D7760809
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:39:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rIADlzQKrrHr for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 07:39:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7192607ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=j6HqlEaU
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C7192607ED
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:Content-Type:
 In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
 :Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
 bh=wrQWhYiiZFhfgLoAPjbaZebjYSxpia6SDMvWXGnJc3o=; b=j6HqlEaUzwdrJ9igyqoXB0vNql
 xphlCUvnz5LUftOPSVfv9IjMkjUpmP6q4fTjRzulpvH85RD0H7YPUO6gbs7VYNoIUZwyZUQb/t6OQ
 UlE+rqujMJmsV2cn5GT57abZ+h/by4xCySuCQEMBARSqtNls0yejaZS2R+e+yQFcH3Lm5DH0l0I+B
 EbBRAZ3tGujCUC/gRmsdbJLEVO3lultkrQ6/ONIWwiUht47p4KQbD66fAEWBkJfCLbPoINW2hE88f
 LvfHl9DUG6O/eKSk3BOZJrRXBlHL4lbQs1zU3O/P6RioijCknMyXCTeTGnTBAJdfp36CFP1uCvr1C
 2ArDRzig==;
Received: from sslproxy01.your-server.de ([78.46.139.224])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <max.merchel@ew.tq-group.com>)
 id 1xbYkU-0005va-0A; Thu, 10 Dec 2026 08:39:29 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy01.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <max.merchel@ew.tq-group.com>)
 id 1xbYkS-000H4x-2M; Thu, 10 Dec 2026 08:39:28 +0100
Message-ID: <8a288cab-cbad-40fb-ba14-0e04999cc496@ew.tq-group.com>
Date: Thu, 10 Dec 2026 08:39:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "board: tqma6: add support for variants with
 i.MX6DP/QP CPU"
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Fabio Estevam <festevam@nabladev.com>
References: <20261209205138.2707674-1-trini@konsulko.com>
Content-Language: en-US
From: Max Merchel <max.merchel@ew.tq-group.com>
In-Reply-To: <20261209205138.2707674-1-trini@konsulko.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28207/Thu Dec 10 07:26:00 2026)
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/26 21:51, Tom Rini wrote:
> This patch references, but does not include configs/tqma6qp_mba6_uuu.config
> which leads to intermittent CI failures. While the CI failure itself
> should be constant, fixing that is outside the scope of this commit.
>
> This reverts commit 654a4823ee798a30f2f252c3f4ee63f301e8acd6.
>
> Signed-off-by: Tom Rini <trini@konsulko.com>
> ---
> This is only an issue in the next branch, so I'm happy instead to get a
> patch to add the missing file.

Thanks for the reminder. I have submitted the missing patches as a series.

https://lists.u-boot-project.org/pipermail/u-boot/2026-December/643693.html

-- 

Best regards,
Max

TQ-Systems GmbH | Mühlstraße 2, Gut Delling | 82229 Seefeld, Germany
Amtsgericht München, HRB 105018
Geschäftsführer: Detlef Schneider, Rüdiger Stahl, Stefan Schneider
http://www.tq-group.com/

