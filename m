Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D0B606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 17:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ao/xutfF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail1 header.b=UZW9KTtG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=d/ojWskJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2FF5D605D2;
	Sun, 27 Dec 2026 17:45:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3-DptYj0ATBp; Sun, 27 Dec 2026 17:45:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5B0CC605DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798393526;
	b=OpUIzjuV1rWzXrGiWZZe9mXTZ07v7tt72u0RTnIfIb3jqwX9TENs4awhjtRTEpK4T4O7
	 zhXynuFb+ZS1U1jEGDpVsI+f7sS5pPjwraEkaV1IoDICdRI7UBKqeoMyjbyRk8V4oXjv7
	 U24WkJqMCF7NFVjg+IrjalxURiJJSx6jG7LPDQ7dxK9HX6t8IPu6pnHnknTCZSxJ5QIkV
	 oFYBYfB9ZEitHrbl3/LLUXjczRQlMUzlmtf81XseOCT3SIV0PWbhQFQ/ZIuJr/t+z6Is1
	 G9FTIzjrUVUiunRpHhsUHEIM1KEEgs0LOssMN1zdKI/uizdxVyaVtl4IqYbA3b3gEVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798393526;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:X-Gm-Message-State:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=88ARDYBtvLrCpyDhbq9ViXS/LOCfq/ktZY6LZZ0CU1s=;
	b=AuHESc3rhiaf3tMANzrxLQExD5KCXyPqjGTfWjAtd9I04yLaj/o1aLV3fFgk2wpa+TS/
	 5xwxiGt1y3o75O1MGuBUjlTc329/s0KwSOg3CVtXnPxXbDSiVh7ee2h6lUBeVc9IgCSJh
	 3L4IVgPRDDv0tabuICkABz7hKoOPLcsTnSxhE9WI+pqdeE09Q+j86ymy/L5LFeG6KZXzK
	 4j/7Sm8JVhY2fzlaCAJ/z4Q0hnDCcm/srfPx0Ra912qseo1xGya1Di8HP17hNjoj/eQ1s
	 oKW/jY3ZGDuLi9pyKeLvjb2IBd5mL/aWbEVzyYnqxMJoBykF0G2Z2e0ba/FpD7NScWA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798393526;
	bh=88ARDYBtvLrCpyDhbq9ViXS/LOCfq/ktZY6LZZ0CU1s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ao/xutfFYJ9Pvtid30wd8gEuKy9ADsd07cDq5fv//9M1b719HQn5FH78sVaPx5HVK
	 0EFpKh0Lwt06k+wv98mddOaQvDwmWZisore79Muj4abzzwh/9mh0XdTk0kSN1UQbHx
	 t7Qw6xm3uUzFtiUoiCoRKijjhYsP1NrgnelPLpHhZHabDgYZkBxORABUAFYV+spQdh
	 3Hv/FyixdmhGCHuwJJ8H2qB7iA2prNFyuCxwmuQDZQB1n9755YCvgB0tKBWvy3lmZ4
	 NCI0t/T8DHt1UYm8fXV3cjZ6Td3TlVGz1MuCyqt/N2LRy0M8Qps3dZaFZhPF5b4dDV
	 C6fn3N1sWBFPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B0CC605DB;
	Sun, 27 Dec 2026 17:45:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 53A2D3F9
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 17:16:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 398468081C
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 17:16:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rGQJ_WKCeeo2 for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 17:16:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2917980816
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=me@flaviutamas.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=flaviutamas.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=flaviutamas.com
 header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail1
 header.b=UZW9KTtG; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=d/ojWskJ
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2917980816
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 17:16:18 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=UZW9KTtGYKibfZ6XD65LycW2CgKDYAVZsLCRijh7KD6jyg9wj1cm+LpPGPE6UdPiQoMEXygws329TtPk3AzCnh3zBsZFCdaT/sZzyewf3wEKAYyY341yIXMGpce+vIEeBqkrahQv8Rdnd/iebmDHNiR2urcFWV9YigG7Nw5W1TgaRj0HUUxJZ0dRKyx/b13E3EwLZjE0/ZsXAILJGF9Cxf11l+uqBbQq6WFopx3zZKZNkHzxqwmXA2XOOJXrdZ1UtVJcnbjH3303LRfgLjbykzQNZJRzASvtQ7vnMUDoyVdB6wwJC7Tr3KybnmMiFfacc2SmUM8JRKEDmmpvoKsNuA==;
 s=purelymail1; d=flaviutamas.com; v=1;
 bh=TKykz5CErTMpkUklXw93S5TyULiRoXAL3KoiODm2pPM=;
 h=Received:Received:From:Date:Message-ID:Subject:To; 
DKIM-Signature: a=rsa-sha256;
 b=d/ojWskJmPWPPX3QAB0UvGw749/QUxhUk9QfWvgBGv1e1KtZQnbYk4nO1PFTdMOomCEtrglQ9+WNz9lOgI+SWY4WyCpNqbs0p1FScafYBK9LKtUktMGmblzMN/ve2VwOsOCnXeOsFF0l5hdNEyRGJD4FhRjI3Jm8FxlHAeeFYQfh6FoyTWyuwtxOim8PORn9yl/rpptKN0TGZZYdGsYCmwDiLq+D456gzMWB3xAbagPNAVBYt8iOWL37oIRkfKtn2ll3JB3qApr6lD7fkP1gBagG1hWTi/wLiuv77w8d7tOpwCyFvE+7g56XlpFozM2p8x2GYtuvWOKCHPWAatFQtA==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=TKykz5CErTMpkUklXw93S5TyULiRoXAL3KoiODm2pPM=;
 h=Feedback-ID:Received:Received:From:Date:Message-ID:Subject:To; 
Feedback-ID: 10499:2367:null:purelymail
X-Pm-Original-To: u-boot@lists.u-boot-project.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -580929180
 for <u-boot@lists.u-boot-project.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 27 Dec 2026 17:16:08 +0000 (UTC)
Received: by mail-oa1-f46.google.com with SMTP id
 586e51a60fabf-51b53115692so162774fac.0
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 09:16:08 -0800 (PST)
X-Gm-Message-State: AB4q+uHmF483B+SGgMH/XmAXr3PbVa2boJ+ozVPa7Q6jVxplagAL284f
 buwuiipqFHk39vLOjr+65vn2Q9R0VV+doS3Ebuo6tTOicIARKxm8ly9HUQ/5Z9ErgvV2agLYFwm
 8F7S0auU4uepljm2Jmt4mLI0V1++aEkE=
X-Received: by 2002:a05:6871:d085:b0:519:efb6:49b4 with SMTP id
 586e51a60fabf-51a7702d657mr24041276fac.3.1798391768188; Sun, 27 Dec 2026
 09:16:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220-b4-xhci-usb2-disable-v1-1-269887b5647f@flaviutamas.com>
 <aae5801c-bb19-4a7d-bf95-58a9cd362d46@mailbox.org>
 <CAKCn7JGvWjf10VcRLea-fWpL=OcYEE=RvxTDd4J+Q3tQBL1RLw@mail.gmail.com>
 <82e9595a-13e5-44d1-a8de-8cf495be88bb@mailbox.org>
In-Reply-To: <82e9595a-13e5-44d1-a8de-8cf495be88bb@mailbox.org>
From: Flaviu Tamas <me@flaviutamas.com>
Date: Sun, 27 Dec 2026 12:15:32 -0500
X-Gmail-Original-Message-ID: <CAKCn7JGtSYkMD+1d0TozWgvHzjG0ALgnUBmekjy90xeKE4Mcnw@mail.gmail.com>
X-Gm-Features: Aa3M54pMrsRypEVXbMVS-6mVY18I_JhbwkQhOklxhLVOus69AaWzEDlhOU6zTxI
Message-ID: <CAKCn7JGtSYkMD+1d0TozWgvHzjG0ALgnUBmekjy90xeKE4Mcnw@mail.gmail.com>
Subject: Re: [PATCH] usb: xhci: Fix USB 2 root port disable
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, Bin Meng <bmeng.cn@gmail.com>, 
 Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:45:25 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>  And is there a Linux kernel commit which implemented this ?

The original implementation, 6219c047d3fe

The u-boot xhci code is structured very differently from the Linux
xhci code. It seems very plausible to me like this was just human
error in porting.

The USB 3 carve out came from 6dd0a3a7e079 about a year later.
