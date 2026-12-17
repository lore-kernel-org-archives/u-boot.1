Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B075C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LrHJuoEk;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=EWjgLeCI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BD0F60FE8;
	Thu, 17 Dec 2026 20:08:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nX2L9k3ZXGy9; Thu, 17 Dec 2026 20:08:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7D0360F8C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538090;
	b=kOFB30Rel3khW6nDoMxPTp7dvltfUhAfIWBcP9wHRUUnDLx88rGpRrLc5kEtx4lFx4RP
	 4YFj4AAhbOv1VYmW6SQLEIrysU3ez8YNZ2RJqKf8IQEJ9tcuAof/QT1AvoZV7sKPEzhnK
	 VHTMU5r3zOPUQOVsu3mCFj5194Roy8cVTWr9/XI3RFkz9BL6W1YQa+lASDeyvJNHoENAW
	 Q3O2t81D0rJWWFKtbZakcNHEEmpDaBIO3wukt1UL/Xi/Lfwa1V4kCcPmRlJ343IeFShlw
	 MGdKtrFznKSM4tQDAfkSGGmzsySglW4RFs2Ebm9f4dKa7Xy3Nn0NCqLQRVE2Htt6Cig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=xyB/ppWYOkOLoFlH3J2TOOdfdML6w9pKMv64RFT3J8U=;
	b=Egd3Z6Skjp6NJxvXjHnPxG6I78YzJlgjGajT46AFAaajOKV8PMBlIaZqZqsmniOxskY4
	 3E3hu8RIbo+quos03OlciqmhgQRhBEzfiAV2M5oM5TPlJS7vm5RUqW4GLcBY6CC1CS2ar
	 ZrITFQ5l8Rl9Ndg2qGyzR8HubpNPkfQf9PMvVDQpfCeH2yFCeO6wjRSogHrjsqmGjhS7u
	 OiRFngOk4Q/CE5QLYQF7hlUxemhxadxfCgb58mEQZqBl2YjpjBFKXIzAOO6aprjsF5kV7
	 xpjzsZlupYFfLe5q3Av1U4N8L9s9mhf9AUizprHzu/O+drpzRugcgjsVNp2m5QCV5dQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538089;
	bh=xyB/ppWYOkOLoFlH3J2TOOdfdML6w9pKMv64RFT3J8U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LrHJuoEkQQmv4dghL+Z55fRrY8T3wPCwrUKKe2cXacbl1SirDyQo+DcoPstrAzu5l
	 JT/dTQ4Xtb17/LLxhBu1V3lFd4Aa1dDueJYMkJOdABn/yhQBLGNa2IAAXu7jzLsb+1
	 LF/xXklhsQTGJTbdg4iLnsllmnonE7uEQWeBEQ4bq5SN3mOrehDGwAmODhv4UNtNiw
	 u2X2zJCcU8ShPLoYLcIso/UkcnhO2b7xRzQLzxb7G+1Ahn74Mo+C/gj7xyFMBljq1L
	 izMnEA28XIdc2ePyVuE15gHInH+yqag7ivk+aKYRHOifI7wnrtcw+Jt4DeRJ1WijR7
	 eJIVE2HxtopEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7D0360F8C;
	Thu, 17 Dec 2026 20:08:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE380C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DA915402A4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cm-CL16B-cyQ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2CF4540284
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2f; helo=mail-oa1-x2f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=EWjgLeCI
Received: from mail-oa1-x2f.google.com (mail-oa1-x2f.google.com
 [IPv6:2001:4860:4864:20::2f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2CF4540284
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:55 +0000 (UTC)
Received: by mail-oa1-x2f.google.com with SMTP id
 586e51a60fabf-48e9476e26aso510453fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538075; x=1798142875;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xyB/ppWYOkOLoFlH3J2TOOdfdML6w9pKMv64RFT3J8U=;
 b=EWjgLeCIqQwDTW3Q491anNFTLBGCWhrNOOydoMPoDm1IgPEuD6aHkV6WZDlPeqluDU
 0Gh/w2e44Q2aba0J4xu2l+YCQ63CUSyj2Z+ODOmhr+lW8aPWlrd3xh1r5FUzq7VijBfh
 mKhRjT8wwFaCoZT5KdwZartq9oRcPyh7C1RG4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538075; x=1798142875;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xyB/ppWYOkOLoFlH3J2TOOdfdML6w9pKMv64RFT3J8U=;
 b=dok9uLzhFON+cXdoCzrDx2F9DpY1TpytjZb8VZR/YCNLnlu1pyXnANoBQb4nPDpucn
 AXWp/L0PWN2iHRrH1TOrFmCMpCYKlGGLJ8lO9ZYIpC2bMiHWr/ldXfA+fQanP0y6oim8
 ei/rYHpbP5x/X3813j8VsB2EEAfU/WgqcTDhzNEEvQ8LUlaeUsvamRDoKeF/mKV6FGD6
 ltPPWU1aq6PQ6dOgQIyqxP6cWEK7ldjrZ70eRUkjbcfQmqK6zY+k6hCPnlZsNZv55fUb
 p54u0NT1BEatoDnOImVaw3I12l9uHgS5XF7aT0KSVSXT5pYcEbtCYXEs4Y90qIkn4P52
 CNIw==
X-Gm-Message-State: AB4q+uG2zBg3pbUoHHODLIKQSIDZdExq8r2/fvSA0zchE4wbizF1Qq/o
 imgO6ftQm84GXqe2VGMXdoDs2tveB+FcGwjy7y5DQLvn1OVC40rDL/ewkBMVDM3zIp0=
X-Gm-Gg: AZFdTZfo63DF7T2GZJ2Oi8m0p38wkwVri2GdLyqcbi7tBWcEMO/Ib8hT50gkRumXl9f
 ej1mas6pCW4+mDLJixB2JbpjOYWwVNvgTiy2Iw1wOA8xVXwR6h5S6amuNAz8QCdJXB4R2/FAAT/
 OwI8qS5FLz5B3VGYQadzmMyJs6wmUOqTp6icu5socAUrV0EEhm0T5xnhJ+sET1aJwHdIJbuYmKL
 Ew/miiTBqefx2Joz7iduiO1hV9A49fm4wHX4uWMRTqCdA9TiVwMkKvGx3gJFj4gx7SjK3aNkIlS
 tjv/uyfzKaY4YxALK35fAPzKNxuTWcRzuVl2UI2lsP2YN6E8QZHI2KCcJPPMxK+e01LeWIsq/xG
 hsQYuu06Ft2lyLEdMDbgonUPlOLI4w0hRJtmoTctKAuk5GFK3SpjDdgExITZJCrkt5uTPfolOgX
 KUkmNIuWcAfAfq+9EbHkd7b7mLHdwIThcXWs5A6qLYjd/1vSw5vrKmk6zUmL2P9RCJFib0XIS+G
 yuPE7vyJO+I71Lz2YX3Qa6j2mQ0fNdxpdylGsd8tG/yz+VAa/rCKdYgqm27t3bff2Fkm7HRhDLi
 N19B0mJkdzME2bYVdO3oqt3wD2WLWreFlS5rYnr7/r8e9p2ApvClCm3jwMiFuN/88h44YVqfZRB
 qfvyYfiTyZ6D6wyBZAdWVXFlr2s7sqGqNSizOI3YRGW+w8L6Kms7+QKoqlpWmz2ntSSetZ1odDy
 6krJAZc2+iw3IF605IeCsv4UGiHVFcO0kUp76nhzY56ehUD0XQ+LME9c/jTv9uGs47Fuyu0wbD
X-Received: by 2002:a05:6870:e96:b0:50c:6264:f304 with SMTP id
 586e51a60fabf-50c89e43449mr2023355fac.1.1797538070022; 
 Thu, 17 Dec 2026 12:07:50 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:49 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Dilip Mallavarapu <dilipchowdary21@gmail.com>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261116214333.17947-1-dilipchowdary21@gmail.com>
References: <20261116205502.14884-1-dilipchowdary21@gmail.com>
 <20261116214333.17947-1-dilipchowdary21@gmail.com>
Subject: Re: [PATCH v2] fs/btrfs: fix path buffer overflow in subvolume listing
Message-Id: <179753806909.1207756.7580555090783987270.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:49 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 15:43:33 -0600, Dilip Mallavarapu wrote:

> get_path_in_subvol() and list_one_subvol() accumulate a path across the
> on-disk inode-ref / root-ref chain with strncat(path_ret, tmp, PATH_MAX).
> strncat()'s bound limits the source copy, not the destination total, and
> there is no depth/cycle limit, so a deep or cyclic ref chain overflows
> the PATH_MAX path_ret buffer (CWE-787/120).
> 
> Use strlcat()/strlcpy(), which bound the total length, and reject the
> path if it would be truncated (which also terminates a cyclic chain).
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] fs/btrfs: fix path buffer overflow in subvolume listing
      commit: 26a0364619c09f984c602caac627c3511c731b46
-- 
Tom


