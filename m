Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF220606A336
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m3Y3qqhv;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Jjq3nqa2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B19A340640;
	Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NgPV6WafDGSf; Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 15C874064F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969552;
	b=gcRyTtnYacYbx1cxqP9E4sov44qFM9MUqAJYDlXUMXqntmx4R0Oge6kee0CNgztC6XX8
	 d6lFJ7R45yDbM9c9RKLAaUsKKe29FocUc73tz2Xsme8mjXsNLHKcKxouTsucKU9ltwTDA
	 K/pN6t0/XVouGpH+WX4S/JhMkcwOuG5gczA7NFfrbVaJDr3TvypuEr40R+PMnThSPZBGq
	 K+rTl7+DcsP7fFGwhNsMK7wXkOe2e0ZGWwop1GPsK68ibGut00Z+TWtL/im0+zZuyZ0Z+
	 CxhZoCGWS5drTno+9UFLQ7XYYDMNtn3t3FBnl5wRol6AXQJLiL1aDfeaU+CHugo4X9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ts7ugV2TBNecPHIz1eWkLyyf8Y5IeAd0hbMqEBVxxHk=;
	b=qWEBqwf3tHGPhC6wwLu9qLubxrnn+hxGV79BYfRe8HI6udCwAWmGnYN+eQRpHuSPmwNN
	 j/Q13sFRAhCQu5hzrn2bIUqNtqp3uIBMGHhwk0aXTPrskvsoSAt86gaIrWB9+kaskfbGU
	 bDXGnx0OLS0hey1PvYnrT4QPtrZMq/If7QKn9AU3Gi9690+VMQqgB0WEiajzq5e9kLh/8
	 yGeOk1pPcZEiExlccn7wIlQ4Sdm4XBWCjef3+ejnXMnR2G+bNUVWxoT6Lxx6Z7bVCNIh/
	 2JMUqAGNgReCbraSiaudCLsaJReCBSFTxqYwD+kne+QiyIBHjBoPowzWWBP28VWexMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969552;
	bh=ts7ugV2TBNecPHIz1eWkLyyf8Y5IeAd0hbMqEBVxxHk=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m3Y3qqhv8ZxogNbeodwlJzEbEPp8fuMG2/GWLOPquV9n1nUWexwyhb9tChWUOnUnX
	 NLaqGr/HQObulq/FLw3UY3WJbSf6KNr7XYkmU1iqqxRKApPhH5HsiHai23aYxc8pvH
	 O5JyBk3ttTFvCs8bhPyANC1WFS1WlQ+6YjHmAj+TGpWghvNm9rRq34fYcFrT4iT/I6
	 cMdSiJODtu27JLfY4vWJwTHt9RtCEbH/yDxZNvxJVpbTHh9US4Sa1MtqPnGE96S0l1
	 5g1jN9TY5qkdTVnQJ0DBxBBB82utPo+kNuPIZWTSH618rNftWp8BDBm9AsHnDmDZS+
	 suAwmt6qCNDog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15C874064F;
	Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 70112352
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 55BE7400FF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 15pUvSkKYNqI for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4929A40098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=Jjq3nqa2
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4929A40098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:08 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jv5YP5Q5PzKw4q;
 Tue, 22 Dec 2026 20:59:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969545;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ts7ugV2TBNecPHIz1eWkLyyf8Y5IeAd0hbMqEBVxxHk=;
 b=Jjq3nqa2fb3+75bDy9YJ90LAB8SW3t1x0vQvP/ou16zqJpuwuSsbHGMlJsMBrrYotzo1mE
 A/HBZFNMUTYa/EgU/hiG75pNx9hdYHqAwK+WRWhgrdJwGfcXTZ1N5HlkbcDCMn8ZkFlGXU
 4Q9o3jxOHtiE6SB1y0PQhTmWa0EpeXVVbR82TZfDT4X9EQ94fI06t4+KLgbl1cQ13PZCm5
 GmHIiTwo2ZKcT6YwuXG3WPngxeV0NKTDtpUd4H0csQvsdMPph5Xvts7q8oF/n2JHrtwiRc
 R9R3LJyH8RQzt5e8ZW5qZAOKK3sx9iPWWVSvXNLLukhUA/bXYFwTMPqdebOHPw==
Message-ID: <5c774cc5-a44a-46c9-bebe-47d9511dc07d@mailbox.org>
Date: Tue, 22 Dec 2026 16:49:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v4 1/8] env: Kconfig: Only offer CMD_ERASEENV with an env
 driver that can erase
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-1-65d35a7f7e67@baylibre.com>
Content-Language: en-US
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-1-65d35a7f7e67@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 5fb250652a893ea831c
X-MBO-RS-META: kfji7itpqx3cabefe4a3e8cboupaeg4s
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:47 AM, Clément Le Goffic wrote:
> CMD_ERASEENV can be enabled with any environment location, but only some
> env drivers implement the erase operation. With a driver that does not,
> such as the flash, NAND or FAT one, the command is built in and only
> prints "not possible".

Why is it not valid to enable ERASEENV without any env driver which 
implements the erase callback ?
