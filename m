Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EF3606A335
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e7p7ceTG;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=TttkuKaf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E5776080F;
	Tue, 29 Dec 2026 15:27:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3eEVSjW5nM12; Tue, 29 Dec 2026 15:27:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3BC2460851
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558075;
	b=JsAZVNUlz5jS9GEo2KU5BAwms+pIO8DLh+A84JCKL7GmFgitULnJYwS7lOomLMlBb+BD
	 rFuy5Yi9aA3uTh6hTCKvos8nmYy5JKuD4/tlKQ5/zAHwf2gwJcEqIYTA9Iw3+ojZipiiI
	 hNrHuGih+crVXkid5rYOknoxSI44uiq5xikVkSqGQegA/kTWo+C9aqYh3RME/qAnHmZIe
	 lEQ9MgN1/dmCyp1Vgx4w/UVKImYtq02EvkJF267/JfNtgihaJouZJ0mGNTLh3//c0TiVM
	 NTDKqwn1Xj9bI+bzkCdiK3hm02ZSpD6KJGrs/Eq96QCN+FwfrsNmGoWLnDgDVmHKEXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=gU/wFpqexLH6ws8+ePrt17fa9EqVXbKNTVMEgf9HFf0=;
	b=Djb9YtWW0QhiUPn6IJC+mTFgG0+5LtCeKI8ofKc0cmprqro3/er77nj7yKDbtCSnYvbQ
	 wbzoyeoGziI2Aj4HGVraa3++FIB7msJOiKoKJ8myIW/2igk8NTz4SB7XS3aSC52FfP8me
	 3uorU9HyQ7gHD3ws0v98956a/+2OFyOI8TwT0/A7HH2ooFG8SnnA5G9PsrIMvpIOWjbiR
	 BK6ADMN+Y0JTwqNdTUpl/XUdTRnKhtGaWR78vqmAuqwIrpKT1KJmTr2DXonBeTsJACMOr
	 TG1dxtXXYqlahg74CboaDd0M7h3K9gInJ8ZPRDY+5eEs0vtkg6QxSTnOypPvcLafd9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798558075;
	bh=gU/wFpqexLH6ws8+ePrt17fa9EqVXbKNTVMEgf9HFf0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e7p7ceTGUglN1TTyNK7gltMd9zGfKOdcTSjWLNwUeUvmshfUsVLcZdisyBTrYOXnO
	 CnrGjL5m/nl+aFL61RH2QGwkjSp6dcCirtMDT5jGf7UKp3TJrtNbrjpiv9xSxh1KXx
	 B1fmG0H+WUJXUEKgThgQD1u/iAhIFhiE6eim8G8xbrKT7RgQr3ErF7YpXbGk+Iun4M
	 QKI++cUBcIuOv/8UF0TJNkVOYGYeNlqCUKja1hIkprdNrzyq0qdtcF9Gp/XQnb6Xzz
	 XWSPsjZhee/3nFd+lr3roWn33W5NjJivXxCrFXvaAaPOLPurYgU3QcB0Sr2Q2vA8VG
	 Ur6M7p7IE6rAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BC2460851;
	Tue, 29 Dec 2026 15:27:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CDE38296
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CBBE3403C5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n2qY_8t5F_4x for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 15:27:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2A83D403B2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=TttkuKaf
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2A83D403B2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:45 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-7324cbf47c8so3085855eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798558065; x=1799162865;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gU/wFpqexLH6ws8+ePrt17fa9EqVXbKNTVMEgf9HFf0=;
 b=TttkuKafsuWT7VtlayGhdkIvhL5K51My3jATAcg+0XsKIvwZbb1X1l7PJG+mNUYcs9
 qb1nJVBV4uSS1H4bEOz5XpEyxTjVEMwuE6RJ3aT47o4RUtxSf4XhqgyU/AobWlMMx1h+
 aUR/K19zgZr+CGW2Zr0wdHDyjzBMIcSDnmjdE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558065; x=1799162865;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gU/wFpqexLH6ws8+ePrt17fa9EqVXbKNTVMEgf9HFf0=;
 b=wz5YAMkyYM1tkLqyaDivg5LJGMt5/osjTqqvyUhEaXXsQuGqL+dQgJezSaBm/7n4nl
 fkz+QGryBYIVBAdDl6KNfG/Fug8BhixU6lAf20yDS4snYSzqkimE71d/FESZQFUO3Cg/
 +RCyZRz18UzGw5gEbNBoMdiUfc4uOtQlB2OcKG11H056zPwkh7zn5O5O8iHCvx1iXD6R
 Fdc4C7/N5sNk5iH2KUyhaOBxHRLLr8/xQ/sB+NKMSMrT3+NxDwtEkbiGP50OADJRXozC
 34A+C7zpZtudxAl3c6PWRQeuJL7GDIWwThXLtRlcz0NfqvNYuZccKaQ2/9PkcWO2Ul1V
 PHAw==
X-Gm-Message-State: AB4q+uF/tN38hCkv+WvuLfTrc3Ju1+bPeQ1Uf1JvOvf9IQl+NM4t1uMw
 Jgsd1K5KuL0FFvQag5ar17ejo9FaKY97M3GzTY3j+DtSj1MWlFaCoeXYxTppzYnKYfpnn4K2Ydt
 MgUoD966QWg==
X-Gm-Gg: AZFdTZffQ8FTucKnbSwl2vK07sLfKuyU8vi0tvavM9zG2UJSJknx2iA7fPlGuDVKgHz
 nnwppXjNZRs9rXBkgjrtyDFW20IIBxZdGl3ysXASEw0W8gGblKTWEbNWSVEaPy8qZzEeeY78PBX
 93mokdU5/JP7iHnxUXMlULMMl3iEMN5/luG9MOOw1L/1kk+NlmImdoHYwpqDMpa+KR99GFXLKPm
 iYq6W+BvSs8xS5f/I1yzvX6ziEXhUMuw+Vz5P7hzADSKTsdXf+WTlot3oxiKBWcdNm0S9k3uCzP
 sS6Y+vHkcoGU9m0uJybGkboWnhjFBGW3cy/jrd0P17wLH5C8XEPDYiOzLVPQ5h+DIjYIVzlrcnX
 CX5bbP2sGv9UC9sHphuHyG3nfw48s7SMvpWqp1LhMGuGCCu5onQwUzsM3GKpe8ZLAcJori72swi
 S1Hc2CiH34ODxF7El9tQsgiTheOPkwwbi0+0j1iM/ih+QrOSwBT6vGBmrF3rhJccigOvG+W9G/v
 xrAoX2SZMAJD8PpBguw2/xr6fgIOoK5NsMgwZuXOnJ1Rw29qmzkmvY/iKEASfVXiEBUCKCIPHYJ
 d7KTQrFIHWJTDGY/PxJyP1r0vvop1XIDLhYoDdae9sh7Q1DJ4Sh10gJj+OUQcogYEPyeSbEZnc4
 HI2jywZyv6exoHUwasX8XcJ5DFNzpX44Xu0neYnlwUrqNThw8IBAjJNdaCCEwD47rnoemY/rI0D
 mwrEhyq6LzdqmpiLtFulBj4llW9fLbRVPqgtz4jnEMsgA1pk/bJuo=
X-Received: by 2002:a05:6820:2204:b0:724:59ff:1d4c with SMTP id
 006d021491bc7-73ac8737e0fmr17961389eaf.77.1798558064976; 
 Tue, 29 Dec 2026 07:27:44 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6b8164fcsm23129774eaf.13.2026.12.29.07.27.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:27:44 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Petr Hodina <petr.hodina@protonmail.com>
Cc: David Heidelberg <david@ixit.cz>, Simon Glass <sjg@chromium.org>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
References: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
Subject: Re: [PATCH v4 0/4] cmd: button: add live monitor subcommand
Message-Id: <179855806422.3959964.14165991507858183296.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 09:27:44 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 01:43:08 +0100, Petr Hodina wrote:

> 'button list' prints the state of the buttons once and exits, which makes it
> awkward to check a button mapping on a phone. Add 'button monitor
> [timeout_ms]', which redraws the state of all buttons every 100ms until
> the timeout expires (default 5000ms, 0 for none) or Ctrl-C is pressed.
> 
> Patch 1 moves the state printing into a helper shared with 'button list',
> patch 2 adds the subcommand, patch 3 documents it and patch 4 tests it.
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] cmd: button: factor out state printing from 'button list'
      commit: 7e1352dec65e219e799ad3574f07298a494ccd38
[2/4] cmd: button: add live monitor subcommand
      commit: 9263f473453739981efdae4f0940908b6445f0b8
[3/4] doc: button: document monitor subcommand
      commit: 9a15f2df99130796e535ee88ebfa0aa3794b9e15
[4/4] test: button: add test for monitor subcommand
      commit: 9a8e5d08a371c2d27e04b5653b1d09df7dcb2b33
-- 
Tom


