Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FF4606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 02:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YXxZrR+f;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cGKYwMiE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A101F40AA0;
	Sun, 13 Dec 2026 02:24:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id av-rH9U0wgUi; Sun, 13 Dec 2026 02:24:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD1C940A93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797128660;
	b=nEQucMWuLBmXgCec7/WD4GxWCEaNZYNf0k4ngwwWO/J5OeC9igMOp7tQ4K1ANWs2uQiE
	 Ro99FNNghOpdvrbTDBdxoVTLMM/n11VUVsb21dwFKjaqzBGn+16EsY+oRNa6fxpNG8MFX
	 SH1R7KBqs463nB7L8dSLZKTqqmbScs+yYAfNGg7P5mwhMG61DERUJ9GfXZMfFSw1JG2Hc
	 tUqWBNjlcTzlAFOUnH5iK4iWoIZ7hbOpLGTm4R7jsSukiD2z69gJiZVxofkiYRnOmUYoR
	 dc5ZAl6RTHHnvxeDPe0XCZz3AXbVq5GypoqmhfPVPt5GBxZRbmulv6tBk4H2XCi2xKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797128660;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XlWzHfmUASx+kyHAybJjNTweEik3B7JtkqEOiW19mgM=;
	b=oKYT6meDZugYkJSxKUvXLmHgsuQe3M2K2bvQGIc71e32hFoWtyK9FDU/k8WfSh89MgTr
	 0z9BjWt51Zt6m972pENX+TDI0blv4fAdztKBiaXHNe8A59ZwpNnWNqfwGCnl/6oiSOQZF
	 YvkReKKOE8ro8MsH7mWtUiTS3tlEKgbh7jITna9Nrs6EUl18m5QkDtcN3ThPGYzxGt72f
	 FegUZQxUSLrUx2e87MQcxT98VgFxMZDmnd3seszosR0UTYF+JY5zTfmbL3oXZ1CYfuCeS
	 oyxttqa5bRxlKOUSakyTBFDb1v/TE/2GKAfqv9TiVx+5uVtDHWi8pWg/JgXk4o8y3og==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797128660;
	bh=XlWzHfmUASx+kyHAybJjNTweEik3B7JtkqEOiW19mgM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YXxZrR+fO/7p6XMc84PdbLJ9FbhOvw9evQYVfFwG3JPL1rT1o7zbk2Z9JdBfMUn/6
	 G1VIqJGrQF/XAWUq9JSAhzLtzA4IufGDdoJnsEfSOtuL8yA2ORmNgLC9G06/UUl9w9
	 H2L3uzv3wLuuNyWrdQxxPAPQJj0QzJ5qQN4+p7pbAUBMCuomtgY5mKF+3k0JNFBh+r
	 2P3mjMFthAY2HBdP2lPrJNWwf076wRY1LnsFi26qhgEGOjxClpJCQXvDlwCgv6+nQN
	 UNShBl920O6lwoWcXSB6UlVngztfRvh1M3EQMdG7tSGh9HbqT9cR+IU7w5TOPL682y
	 tBfXwveCyz+NA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD1C940A93;
	Sun, 13 Dec 2026 02:24:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EC65D2DF
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DE29180F87
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ROSMNmhQexCK for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 02:24:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C90E580F5C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=cGKYwMiE
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C90E580F5C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:15 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jn6ZN46H6zKmGZ;
 Sun, 13 Dec 2026 03:24:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797128652;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XlWzHfmUASx+kyHAybJjNTweEik3B7JtkqEOiW19mgM=;
 b=cGKYwMiEUsgUySvHJNOi9RO+YpIsq8VqyxkEUXXu6OtKerrFxDpXcC7bI4WjS0jcw+ETbM
 JweMpjWgRwXZFookdQCE24u+zSepnWsy1Gmigzr1N32NYnhpd1NUKR6tDUtCyWi7BbRM0Z
 bqTyzqHsTC7wCAhpMas59Ug4jJRyQDxQ6M77c+f59mYTU4aGJFYcWPuaT1CVXSenG3DRGD
 QhQcQyWjDt0gvoGP6DYE05L2PulIoWlT4f9KyzRi32DrauwljFGNrCwIJ9GuMddI2Rivvu
 xHzHhpn3S8CroBf4CxTSskV281Ex2RuegXsdv28Pp5QbybFbZHpxVEt/tIwmlg==
Message-ID: <9281edc2-7182-4294-9cfa-1e5dbe4fe3c1@mailbox.org>
Date: Sat, 12 Dec 2026 20:28:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 7/9] usb: ehci-vf: drop the port number
To: Mehmet Fide <mehmet.fide@gmail.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
 <20261207171029.3605814-8-mehmet.fide@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261207171029.3605814-8-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 9a0fc25d9239ffa41c7
X-MBO-RS-META: b5fq43i97dme5srhgjbsgej4o8nzpbe5
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:10 PM, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> The port number is left only to pass to board_ehci_hcd_init(), which no
> Vybrid board implements. Drop both, ehci_vf_common_init() cannot fail
> then.
Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
