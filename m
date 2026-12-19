Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184CB606A331
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AFVbFedL;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=kja12GmL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E8E482349;
	Sat, 19 Dec 2026 07:24:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zonsJdWUqni9; Sat, 19 Dec 2026 07:24:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF1CD82330
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665064;
	b=UmApetpd2C5q9gq8VNzzRfdhSosfbwUTTJ5nlEkFVr/JLdFChjgBEL+Yjevhxg43V6Jg
	 sq1vVlP5xj6i0lXDsulba1h+VahDW7Bg2VrPLbOUseu77sinxFfj0W5xrdcEnYrJIHOU7
	 EcWuPHOCYA7u5xWQiF5WZGEB7q381PYUSYK85UDliSHVO32W356pnMqHelwgdItCD/ZM+
	 ZnEJ5zBebTBL2xW7r20q6FkMXhBoSSGoX5vWCupgm7pBLeJpmB7gEACyNdZb60luXU+/G
	 gWKN+CEkKeHe+L2xAnXZLBCY36oOXwx3Ps5T11DzmEniVndIGIwMrZXudrMddbBMh0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3FzpdCrMOQ8TqV+6HgMLj16w0TtmKVNQz6rBbHsKYtY=;
	b=YnfqJtV5TRm+bPqGIxwctUgCsUfif18XCPQEJn1CXXxzF4LcTBmAO+HjcVumGl9VZ0cF
	 taWHvtnCRwXgflB1rXJJ23dbDjOYwtUpC5RE59MXlVkodXPqnWVwa74i3iTlFSJ3gGPza
	 D4F1T3iuVPUClbtVS8yLslYzOxfZro2s8485tUXJm7cv4XAkY3N4YZpGfw86Ig4gqvh/s
	 lB2RoGGHkg7m16KCSPP3SOS4p4SAtb/vrW3/vLOtFGlnxPdshYfiUY/pgF+wRNR7Mbo8E
	 wHNsDoYe+xvlIRT61RyghlDksqanvlSjbKNZSaCTyWyBt13S6C1HI7ucn9f3P9JGaog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665064;
	bh=3FzpdCrMOQ8TqV+6HgMLj16w0TtmKVNQz6rBbHsKYtY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AFVbFedLrXRaL++p20Yg0CEn3sbuVDaIPhGFy3ZZaffN/gW5onCJviiCGgbFmKBLy
	 6Jse1/QQAq/FbBjO0dA1vhwiRktfOt47v/THDTqPrSFwgS9dWDbiiCCPmqLBQDbUAy
	 qRqlzbyn/qCGYOPD7L2TDsK+l0IHoAU5BYUZe+ltkazasKELJkujlYqfXS/QYXl/vC
	 9a/Sxcm8SumcqmqU2+6GhGq/mMBhhDyuPuxyNvfJhUpFcJxhgdYPNG33SfFpt6vvnm
	 x/UzjGnRDZVFKdCY4EVv2rZWD02FyvO4Yb4FAA1rQA153+E51L5F/XjPidHYN0//H/
	 LrHD5ncfgXKsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF1CD82330;
	Sat, 19 Dec 2026 07:24:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 61600199
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:10:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 52E9341179
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M_V7qzqfLHlg for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 01:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C78441182
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=kja12GmL
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C78441182
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:10:10 +0000 (UTC)
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 116E7401F5
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797642608;
 bh=3FzpdCrMOQ8TqV+6HgMLj16w0TtmKVNQz6rBbHsKYtY=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=kja12GmL9pgXDl/UgM3dW95AN1IxwWfoCrEOG6OoyhMKykYme7pP1GnXyvJVkyhmX
 oUxYErWYI1s+LQVJm2doNUOO+KkgxUfZ21FD7ykjj8VSEYC8fmmXbqjyYMOjINgSZw
 b1C0bZuMVz0e6lASbfWVTBeC78G+8ZeSTLRnP8H77gt2pGvkmSIQ2ZzSPrMU8Rs9b0
 79i81ImnIVUE8LFAR8GiXMG4Rv4kpEoBGB4bJOqvrzVmBDMftQGY2oMkQycE1owpTA
 k09/90IvZCfGhzlX1QC/VHB+zYnEldGVtc31rPoNk4TexzspNsgS2F/oxGst4IVquB
 GuXouBJL4ysg1d5vF5yb/Yygzx36jfSWRAZ7hCcNVDH3wYEOrn1bIRTgPSGgrQPtkV
 rrmrZInJtZij6jdBqIviQiL1gQlbCzmQ5iKu+7WGOhAFe3u6HSPc5ML7raYm1SGEUY
 LMY8T0L1TdT6Sj+Bttrls7DQqV31xNWC1shaVm+vxm45uYcVRFtCaMF7+NX1bVuJH7
 eR2VkdoN7coVYxr0YNaZ6iZyV7r4Hq9Fj72nneAXwbZpvTAt4oFyLNfLmBPqN9OXsW
 n2nfoplfFTW5pcj5DKgZijIrUVg93KDd6PTkAEtFx20eMTU5GrLhSe/kb4vn5f6j1v
 OpbrRhj0t1emNwfIuCo0EZWE=
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-ce1ba3fb3d7so1481073a12.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:10:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797642606; x=1798247406;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3FzpdCrMOQ8TqV+6HgMLj16w0TtmKVNQz6rBbHsKYtY=;
 b=Xl8hF/jKf7eDrMzmzAaS1H4TQVlf0yQDhM8bflkex5KjpXv2pGTHYPfL12+eU9r99M
 tQEoOj3cBQXpSIT3Oyypueh+seZuOhrEVDdwmXYBZ4srOf5IkPyHud5tg/p2ptT9ULad
 z6ifAe5Yr1+0q4CS7Mgxv6/SfeqYwi0eHK7fluybOWIYyungGpW5riDfR9ufET0+7kD+
 /UF2hWLkWzMvs/dq9sK+2sMN2Bzm0ewWLqVoqlUTHtIKYhjST25ykj1uOp5Uvukd7NuA
 KH2c7UGHkVatqrXnANqERFKZllQfeUd+SOnkoIH/9UGEONbNhKW3iWX6S0IOLan/W6aN
 BOxA==
X-Gm-Message-State: AB4q+uGq1JHsQOgw4yQ5GdzslLVP+wDiYi/lWQZLFY3w87YQBd2vGkHS
 Z18Jfoiqiu1nslxv44gmGHI9BFqaQ1QnjTisbfTP3aoLUMWeLeekA1ecj/BTyR8uzkFsfuAidQW
 aEXfhZjE75APlxYaF5daii0bXOc4rnvZy4UmaaLpz+EHjFVGadYyis0dB+Non/AziHg4bv4Uufu
 J4lYzd617CFRRQP1AxPQ==
X-Gm-Gg: AZFdTZcZ1fHwaXqz7begW3kkwAr9RAHIO8F/d+Bvjl7vtAVPNl89HwwFQfH2eGon+71
 c4U7QUEC5qWX4RR/BrguYkmESdbMKVqFaOLadG8kAW1bW0Vu6CLuRsRCG4LqvqndiF/FEAwLlG0
 IYpjfxH+N8CzsjnsYLyN1Zr6pbUpMSKvAuFMsDxtQ+smuJ/np3+cJlluhLOQqGoXbvzjSfsbuzW
 WlYRtuckld46HQlU6SEnYtQCGFG0AIJxLh8jJ8qka9d1OHZkb+ugRWGXCwJ5VvIGytx4SLLJaGw
 TKCnSBtSLWEEu9XaW8iksw7dP1FhLVaDg/IT03tuxmoRxvW3mRSVLsG0R0BXfETQP7gtJdGkv8m
 DSERQ0kV1XRTqlkhPxgeXnNys8ieqNBrh9Ih/52nN2na8gSbIUSDBB5G1GiOJTkc2Vcrpa0urJo
 CZU0nJFtvQ9t2A7JH5PLCp65Bkhta1FOdGIQgtcms54y/+CvwBjIXIgxKowAUS7q1Cghp6ZM00
X-Received: by 2002:a17:90b:4fc1:b0:3b3:fc1f:a5c1 with SMTP id
 98e67ed59e1d1-3b9b41c8169mr202910a91.28.1797642606178; 
 Fri, 18 Dec 2026 17:10:06 -0800 (PST)
X-Received: by 2002:a17:90b:4fc1:b0:3b3:fc1f:a5c1 with SMTP id
 98e67ed59e1d1-3b9b41c8169mr202885a91.28.1797642605677; 
 Fri, 18 Dec 2026 17:10:05 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-bd64-38ff-ecba-50e3-28c4.dynamic-ip6.hinet.net.
 [2001:b011:3808:bd64:38ff:ecba:50e3:28c4])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b229c3sm1497462a91.7.2026.12.18.17.10.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:10:05 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org,
	Piotr Kubik <piotr@kubik.pl>
Cc: Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v1 3/4] cmd: pstore: decompress the dump records
Date: Sat, 19 Dec 2026 01:06:38 +0000
Message-ID: <20261219010638.1283485-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c36f6e51-a044-4a5c-bbfe-63d132bcf745@kubik.pl>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261128074801.11306-4-aristo.chen@canonical.com>
 <c36f6e51-a044-4a5c-bbfe-63d132bcf745@kubik.pl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Piotr,

On Fri, Dec 18, 2026 at 11:19:49AM +0100, Piotr Kubik wrote:
> On Sat, Nov 28, 2026, Aristo Chen wrote:
> > Nothing in a record tells which algorithm it
> > was compressed with: as in Linux 6.6 and later, a record that inflates
> > without error is taken for a deflate one.
>
> Data that is not deflate inflates without an error more often than one
> would expect. With Python's zlib, about 1 in 200 blocks of random data
> (64 bytes to 8 KiB) inflates as raw deflate to a clean end of stream.
> A record from a 6.5 or older kernel that was set to compress with lzo,what fo
> lz4 or zstd can do the same. pstore display then prints garbage,
> and pstore save writes it as dmesg-ramoops-<n>, 
> in place of the .enc.z file that can still be decoded on a PC.

You are right, thank you. I see the same with zunzip(): in sandbox,
pstore save took 19 of 4000 records of random data for deflate ones,
and saved 162 bytes or less in place of each. It did the same with 8 of
1500 LZ4 blocks made from kernel messages. I got no LZO block and no
zstd frame to inflate, 1500 of each. In this sample both kinds start
with a byte that reads as a stored block, whose length check then
fails: a zero for the LZO blocks, and the first byte of the magic
number of a standard frame for zstd.

> pstore_dump() in Linux starts the text of every dump with
> "%s#%d Part%u\n" (for example "Panic#1 Part1"), in all versions since
> pstore was added. Checking for that line after the inflate costs little
> and removes the false positives. I did it this way in a series that
> duplicated yours (I had missed it, sorry):
>
> https://lists.u-boot-project.org/pipermail/u-boot/2026-December/644069.html
>
> see pstore_is_dump() there. Feel free to take it.

I have added this check for v2, along the lines of your
pstore_is_dump() and with your Suggested-by. It only takes letters for
the reason. With it, none of the records above is taken for a deflate
one, and the records that Linux 7.2.11 writes on QEMU are still
decompressed.

> On the arm64 sandbox timeout that Tom reported: I think it is the
> amount of text, not the decompression. I ran sandbox in the arm64 CI
> image (noble-20261110.1-24Nov2026) under qemu-user, so the times are
> slower than on the CI runner, but the ratios hold:

[...]

> On x86_64 each of these takes 0.15 s. So the inflate is fast and the
> time goes into putc() of the text. test_pstore_compressed_dump prints
> about 24 KiB with a single "pstore display dump" (records 0 and 1 with
> 6 KiB each, record 3 with 12 KiB), which goes past the 30 s command
> timeout of test.py; the run stops in that test on my side too, while
> the 12 tests before it pass. Shorter texts, or a check of each record
> with "pstore display dump <n>", should keep it within the limit. I did
> not look into why the console is that slow on arm64 sandbox.

Yes, it is the amount of text. Sandbox also draws what it prints on its
video console, and that is where the time goes: on x86 a sandbox run
that loads the records of that test and displays them takes 8.7 s here,
and 0.15 s with stdout and stderr set to serial only. My reply to Tom
has more on it:

https://lore.kernel.org/u-boot/20261218072806.869652-1-aristo.chen@canonical.com/

In v2 the tests no longer print the large records. They check them with
pstore save, which gets the text from the same function as pstore
display.

> Your series passes all 14 pstore tests on x86_64 sandbox, also with
> ASAN and with -fsanitize=undefined (no report from pstore or zlib).

Thanks for running these.

Thanks,
Aristo
