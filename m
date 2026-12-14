Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014FB606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 00:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kfY0y6oI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETxJxUxj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3A6640BD6;
	Mon, 14 Dec 2026 00:18:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id feh74tjIy6jK; Mon, 14 Dec 2026 00:18:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BF63540BE5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797207521;
	b=nHYu27UFLutjwlbnqScEUjgW1/yh21+CGAHfH6JgkoVve5txtZqxR8CKv5BsOlV1pCrD
	 145aMrF6fmVgBuDHEzuG3Jro3ke50aClQK7GFd41hYQxDDxn4T2V7dPzNbzj66xMcl7VP
	 F+vpNZqKQYKksjOVpQSfOGJNNTJFagvjz+pA/wL7HzfTrQIJqdpurNNnHjHs5jKd9dZIO
	 wd/UOtMYbrY/fL8kLCoWVraymux4IZr8GK1CK+EiTTZclEZG2m3kZbMhoq3jE1TcpCfCh
	 iDy1XiohsGueHFJjid5M0NuwuCMwD34vcVuYYvofVjnMajEdiJYiwEd/bp4v7a9nb4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207521;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=P4CQl1MiTC/4slLjuLi2nhBeM/fBQ7PUmohGerwK2i0=;
	b=TVAibCu5p/w+KGrz+XmjUD/JZeXHzjdd/89qVITmynNPS51/a9/L78QrLSTUSWooUTr7
	 6iRSpcdyTJNZh/cDDnyxGdj0m0aFPLnHINIZGQHo3106yfBr7lNlcPAvUhgVG3wUADPmo
	 uYU4hcfGy6GVikljYJnzUBOMv91JL8XtnnVcLKOK6MiLT48RCU2nxWsjvvPzfL/VET1xo
	 UWICxkHJn98xMnfJHD66Sg+tzmo8Ix406RTe3A2NxVP9wA6Yo3pLlyyCxuQh6KX+Kwme3
	 LFmIk7For6NXUxmrVLxG1Jv+Ggdui//hEQ/87emCrPpq6FwcCcWoW+MBjYppqGHVAuQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797207521;
	bh=P4CQl1MiTC/4slLjuLi2nhBeM/fBQ7PUmohGerwK2i0=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kfY0y6oIlYjYm1yKFzwSMEndtlbjI8BH019Fy0tl1kPOgU/SAy+Vh+OFhjIJp82l6
	 VewHvfmFFf9yCUSr4MI9ioHeqgoER1T9BfVYMqjJUSO6IS5KnETqs6FeR85TNxImNN
	 dAGxJB8ol7odiSP5jigSDuWREU0CBkSvFslQHd/YEGLJUdDSjZy99Aw2LmT5AFkeUS
	 a6ES3T/xKUDcbioCdtquJCeOCL/ETkUJoG5UPPSuyhGdIMewqVprzJY8W7Hmba9W7A
	 D8pQ+aWHj5VLS/tKPeFED10IC0ov1XVwqGo5xvUXPU2JcUMiUxLpsDjUbkSNROj9vQ
	 5433jDYWD4aBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF63540BE5;
	Mon, 14 Dec 2026 00:18:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 00B26762
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E657380E96
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AgYYyOe3o5Rr for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 00:18:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E1A580D8A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::347"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::347; helo=mail-wm1-x347.google.com;
 envelope-from=32dufawkkbieafjlofkkvdlldib.9ljr-8llqifpqp.r-8llq-molgb9q.lod@flex--dimorinny.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=ETxJxUxj
Received: from mail-wm1-x347.google.com (mail-wm1-x347.google.com
 [IPv6:2a00:1450:4864:20::347])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0E1A580D8A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:33 +0000 (UTC)
Received: by mail-wm1-x347.google.com with SMTP id
 5b1f17b1804b1-4bc3706863dso7444015e9.2
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797207512; x=1797812312;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=P4CQl1MiTC/4slLjuLi2nhBeM/fBQ7PUmohGerwK2i0=;
 b=ETxJxUxjKCVx8cK449Hqr6ZGsv3ARxfw/eCm+1/RAj/zOcQgH7R5sly1QNNE1WwwfJ
 rIQUNJhevQSS+hY/9fBGiEvSM6OcDLBufSkwf4/FwR0Omq5rAvk5LU1NRX73bp1mNpgA
 k3rhvl37Qus6dzbxuTuv5T5fl3XaFWUZJGaMZKdRD8h6mCWl6JuGVOk/VJvKOjo2Co3b
 BO5pFBlxsDDqDct/cO1yUksFckePgAgTJMOUS3fgDSNONpETcUMEvVRpMpGnURyMRFeb
 RypxJtImufu8SakmIbUySrFHZgADW9RjB3vdNQBZO3E9V29BlbBdtQ71INd6UXMvm7ND
 zH+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797207512; x=1797812312;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=P4CQl1MiTC/4slLjuLi2nhBeM/fBQ7PUmohGerwK2i0=;
 b=S/g96BZ/SUw/3uqzkT44nBjDRbhEjJ874ddKw2ynBL+PumNmla7H0S5Yu6djQKiIhM
 C0Lwvqsh8hcQnffZitjgqYbaippaYYhKAELiSKRv8bZyns6HZMDKsSNLTOFcI7Qh6WUd
 YJP8N4EfYe4BeZsVu11QMNzjEmC569byfYW9ywnVBQ4bhybqbli1NcgGP7d9SviT4yxX
 ZMGBPZtZfC+qQyghl6Fmnt9X9PtobICtoKPVQO9meYvlg4OJN4HYNREDM0tPq02/EX5c
 9hhJ0n85CmfqSTPgC33xGEdV6f/kh8DHfIr5uXrVJ4PlxqKgRDnrspY1CBMZ+3AD4jtS
 3G7Q==
X-Gm-Message-State: APuU4Z9RFAPVF3o39FlNqd2gF8T+W/6ke7T1lIS5al+pEwObpPTf5m17
 HeJ/x/zMZ6hlLebismZtF/I9GMaFAljxu4GG60lrl0YF+qjg63JY0YUjnTbG+MnUTV/YBjt4Idx
 x1s64JJj1MMqeKwKY7Q==
X-Received: from wrmd16.prod.google.com ([2002:adf:e890:0:b0:499:de0a:f0c0])
 (user=dimorinny job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4f82:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bc34d58b34mr103281615e9.23.1797207512022; 
 Sun, 13 Dec 2026 16:18:32 -0800 (PST)
Date: Mon, 14 Dec 2026 00:18:31 +0000
In-Reply-To: <28c31535-e802-448d-99f7-b0e6f69aef1f@canonical.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261124211914.3088229-1-dimorinny@google.com>
 <20261124211914.3088229-3-dimorinny@google.com>
 <28c31535-e802-448d-99f7-b0e6f69aef1f@canonical.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214001831.3160408-1-dimorinny@google.com>
Subject: Re: [PATCH next 2/2] efi: gbl: Add GBL GUID names and protocol
 documentation
From: Dmitrii Merkurev <dimorinny@google.com>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Ji Luo <ji.luo@nxp.com>, 
 Ram Muthiah <rammuthiah@google.com>, Dmitrii Merkurev <didika914@gmail.com>, 
 Dmitrii Merkurev <dimorinny@google.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heinrich,

On 11/26/26 10:24, Heinrich Schuchardt wrote:
> On 11/24/26 22:19, Dmitrii Merkurev wrote:
>> +	/* Android GBL protocol GUIDs */
>
> These UUIDs are only relevant if the protocol is implemented.
> I suggest to put both the UUIDs and the protocol behind a configuration
> switch to reduce code size on other systems.

Makes sense. Dropped the list_guid[] entries and the UUID unit test in
v2, leaving only the documentation for include/efi_gbl/. The GUID names
can be added alongside each protocol implementation behind its Kconfig
option, matching EFI_HTTP_PROTOCOL.

Best regards,
Dmitrii
