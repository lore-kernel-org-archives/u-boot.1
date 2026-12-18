Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C49606A31D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 01:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l4BY6c3i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEdHjjGz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 113AF60BA7;
	Fri, 18 Dec 2026 01:08:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Ua4wtQyTNSt; Fri, 18 Dec 2026 01:08:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 47AD260B56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797556104;
	b=sr532HgYWrWSqbMNoI1F8sQMBaXvZuATNkp8T1hAgf5qTwgqHjppaa/NfxUsLAfHh5ur
	 qEApMjLQwMwz+5Hh3S2I9Rx4/9GKF2mqe388GkurjdD4uKUiBaUbGYprCoSeiGOS+93Jg
	 yp/E18W0NIgu/zA5aM/Ivr5VV/JSzUr9uwzDzOyNUsXMb5PU62wIhP2Layz71ls9IYxeV
	 XHEhrsw8vvClL7EJ8FBH2rvKfU19ugdY24OxcxrjotCNRiNLIzNjXd9W8nIZUjxlc5Aws
	 nt5vb0iL6XdwCPCWuZ8CAfnbUNY/I1xSvdS4IqBpI7+G6k/ltHxRhWvWV+3KvKtU/9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797556104;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fN6EQF4GEMsLRnvLEXsY9gLmuUpJyb9WNUlUXviEyEY=;
	b=f4gTJpNR8u25tg96RDgf99otKA2cI+6C0X8JI9KugqWT/oQw1HKueP9x7TipoJ0raNfE
	 qGQbi4rrMOgQAYTiCiFLkA1UJPvPvZ6QB9LnEQkBqiLDdxXhMYguFLn807moiQko0sf78
	 AeYpnni8X635jdkyPMZhgaHe3gbPPo++H8T8pmqD8Iao9Rs1L+66q3jRJNh8pp70kuaJR
	 eSOcf/NqHQD33yya/Q/OLrqi0QY69dxd47Hg8z+1fTBkqRgFVJqPLhvbYuyNvO/ZXAIp/
	 mtJNQ9p5vhgTcW7d5UnjAzu3X1F1DSzqW7u8n+88E6vg5vJzC3Fuuu7XS3lBeLPTSiA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797556104;
	bh=fN6EQF4GEMsLRnvLEXsY9gLmuUpJyb9WNUlUXviEyEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l4BY6c3i4Xy4m1b3zQMwDFkWiUSQ/2mxKLzpQKEERP1+XX+OfeOW1ufnp143VJqJV
	 T+XUl8zFuE+QyDwuHOlXFYlva30yJ7rhHj39PASbHehnErqOxDGyulHKyhJtZT9F4x
	 lpoFeqUdRI7T4zbzQEZxjome6yqGgfgV5FUqqDHriwuak3/yEurYpSXb7PgSobP9fl
	 WdHqSD38FuEVWoH4kag/Zk8y+3FnoWLsdHmZjXywYDywhDJfJrM9EvxdejREMalukA
	 9plVBcwvI/91RlINB+Fdx/OpOzw3r5H9GBMwiYCDfboyZ7aS3TDtkeP1+EJoCI9hO9
	 r7GDeYVIx2GDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47AD260B56;
	Fri, 18 Dec 2026 01:08:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BC18C6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 00:43:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 81E0540D3F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 00:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QbhYalNGqmCZ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 00:43:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DFBEB40D3E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com;
 envelope-from=hyeonjunhong330@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=KEdHjjGz
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com
 [IPv6:2607:f8b0:4864:20::635])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DFBEB40D3E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 00:43:41 +0000 (UTC)
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f56797e5c1so1868295ad.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797554621; x=1798159421;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fN6EQF4GEMsLRnvLEXsY9gLmuUpJyb9WNUlUXviEyEY=;
 b=KEdHjjGzqMkEN4CVm2DJ5AGt14DfNJUiAwi0GmVQXPm/jr0/hc6IWUthV4mL+j4/tp
 OrKetDFZ9ISUsc0SwSfN6j8ag4+wTQywRjvRZNjji88oVu3AJ4ZVE1H4SKjjrOdEaoNq
 o+KWpDrbvpwx35NO03LUYXr+raBsCC/P0EJS/2GX3H35xzGKXZlLcLLzRUnPDMbVQWvX
 mggIBqPACd3NwfsK8TYTQ1gcPtPBQIa/86RpTJdRgQbw/+xa30agAj0C2yZVLJX8KSqJ
 2IGCc2POSuqvs0iIPreSIi4gEySoptWLJiOr3vXWGgAIlUaeoL87/iUpSf2vi1ql3lYr
 PTPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797554621; x=1798159421;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fN6EQF4GEMsLRnvLEXsY9gLmuUpJyb9WNUlUXviEyEY=;
 b=vYxleF9e+3/iZUcAZ5IUscoUpolaNyilvbEGzBBWJ3fbdO99L2s3VVCZoCCMkPpIVt
 epx/4XaoKGnxI8ZIqqTM6X4Dmb/9LtDcr8aGdabOLREQJ25U4llFMS7CsAwCtyQatmJU
 E+370g+HI7bNaL+WI9QF2TCAGjT/V4YHZyrXjXdpNY1MpdvZrpANxAVDvu+3yLzWtfhO
 xtCXY1wjdQ9gM60IUPBZrwgap/R7t8z01iOamFYMmjHtuF2i3WgIB2SID9Tf3EQWRdyu
 UBZg4aWZZtoBOPu11mZk2pe09YmMLGaAAcDQs+/OrLufJO9owSA7h0WAzWqIhnm0wx9i
 KHBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHEufH/qj/I+b4R31XhyvRFk91/erKKBqKA4f9MKyJ9Gu4sUsVf5XfkY9oZ/C37/cMeIKpNkWI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHiST5Bd/ZhNB9+Zakt+nqI1TsB/BDX9+FBmQUAP2POO65U5JA8
 7VNnZCILL7wxhKNk/ufAiwksnlKzpzMg/0gdjxsyv7eJIdDMIvhr02e6
X-Gm-Gg: AZFdTZe+ZRfAzMhe8z8QDNM2/YbaTWRxIm+zfKa16IZRlo0lyxD4oH1BtfNQfIvfyMj
 lUecPs1RoeCfdfVt7uC4m2AqcOmP0ZnRsJckKnQA50JojgnmznFNAlvF8fJGn2k75hWECZPzX/X
 MXegiKwRsbodWFuu7PdKbpG6zfdsbVSxPbB+eziNtwK610kZVzbru85v88CeFTINPgY3O57BLct
 bp6YhncvoXNUWlzc7D+8GGnYWr7MCzWVrVokTwarhMQwg+zJol4s3shZVSlmkSLk3qfyYntTcud
 ppDY1weVuD+JGEAkpFkdzmDLE8f1kvsyE4Sm2epwFYSVvIpWd1hx/u2CiKAGMAwsP/UvF+6k0Ht
 ozgmuo4+T90EOzIsehyXldyf1lB/spitjMI/BdeVb87n3CD56ImX/QYxHuSOmEt0Apyt7A9Li+K
 8lxsDdHHwQcJz9sjp0Mz7ywLKLpfthphDccK9T49ewTdVjGEG0VwNExxwJHs0yu+6QhgMsXZPsZ
 p6ed0b4aodFkYhDX9c0yqn77ry5l672gMhlv/A5TQhCvwGwcLKOnxuXf3tgw6ZiD6FIpjOV74u9
 H/nRVextcLP0xkG7IsDcPGvaEcKVcofYjW4/AeLUH66llK2+K/My9bdMI/fWyh1IVdAkAakQVR/
 TdoXkoOAQ4enbxZYEZPNEKU7dNbfJLYKJcwwZ
X-Received: by 2002:a17:903:94c:b0:2f5:2b17:7354 with SMTP id
 d9443c01a7336-2f548c9d35bmr33258895ad.43.1797554620566; 
 Thu, 17 Dec 2026 16:43:40 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56039sm81930205ad.27.2026.12.17.16.43.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 16:43:40 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Tom Rini <trini@konsulko.com>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Seojin An <love09010224@uos.ac.kr>, GEONWOO HAN <gunwoo9643@uos.ac.kr>,
 niklasekebergh@ufl.edu, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v4 00/15] UEFI secure boot fixes
Date: Fri, 18 Dec 2026 09:42:58 +0900
Message-Id: <20261218004258.69213-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
References: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 01:08:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ilias,

On Thu, 17 Dec 2026 14:26:55 +0200, Ilias Apalodimas wrote:
> It would help a lot if you tested the patches against your current reproducers
> and send a tested-by

I tested v4 on top of master (2b2a68fd2c8) with the two images from our
report, on sandbox with CONFIG_EFI_SECURE_BOOT=y and CONFIG_ASAN=y, with
test keys enrolled (SecureBoot = 1).

                      master             master + v4
  pe-hdr.efi          ASAN SEGV          "Loading image failed"
  pe-wrap.efi         ASAN SEGV          "Loading image failed"
  unsigned app        refused            refused
  signed helloworld   runs               runs

pe-hdr.efi has SizeOfOptionalHeader = 0xf000 and one section with
VirtualSize 1, pe-wrap.efi has a section whose VirtualAddress + size
wraps. Both are unsigned. The result is the same without keys enrolled:
both images are refused and helloworld still runs.

"ut lib lib_test_efi*" on the v4 build runs 16 tests with 0 failures.

Not tested: real hardware, the py test in patch 15, and I have no image
for the dwLength = 0 loop that patch 12 fixes.

Tested-by: Hyeonjun Hong <hyeonjunhong330@gmail.com> # sandbox

Thanks,
Hyeonjun
