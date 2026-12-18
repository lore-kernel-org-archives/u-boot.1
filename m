Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C15C606A683
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zUpXcJ7J
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 24FA582317;
	Fri, 18 Dec 2026 13:27:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X4GR6mvm6QQP; Fri, 18 Dec 2026 13:27:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BE2381F55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600476;
	b=VFETAxVGoD4wZa4zHHzCLIqy47joibebMaze2UHM4dbGyJN3+lX4oG9yeqjDKh2lcqcF
	 lYvH1nc76rsY6VTD149l5z+3AyEZaQYUXfVSKfM/mwtV6M+kPSEfu3DOxKy2ngEZ9pMQ8
	 BksCXi2uPYuzAipDMd78wymLuoAyd62AdtIFOG+1wNzMOUX1oL2Q84Fc2k3iYXYy4h/Bp
	 8n4pOQqgmFP8m6sDdBQG2CYRT8os0284egO5aqKwZ2CvOh1zyfpW86xxGrKqyGgKGugHx
	 Lj4a8Wk0i7vhM6KuEkxkLSJF0lI8Awy5/KBMhYD8CJN2RUDf4iYyySycyxdvRQEtyzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:In-Reply-To:
	 References:To:Cc:From:Subject:Content-Type:Content-Transfer-Encoding:
	 X-Authenticated-Id:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Cn8Ds45Eevzjw87lKMuaVtwr5jyiWMCeU0fsG1y4QGU=;
	b=SyYk3Ouy6WGpk8e4fFKihP6VjXQDdRkcH+tD0TZiAK4wSOaSUhK7JpWy0bsw0ErcMSHI
	 Zkx5oB5lzD/55d7mcgAHwAjtBM3mF4OqMZr/vE+oL3Ifk2vOjQ5UoWyQfNqmHsAAv12h6
	 B0aEWjLNjh7IfLnOlmHChRwoMVOSioHsPK+7u9ayjP+9ihMfG4qOqitNL9+SGkTrP9OmY
	 Zt5wQjSjMnwzPmcDh9bvc+/vzjkpjm4UqPNz93F0Edl9qITCbze/7BsFTgHA44VVWVPVG
	 lvn43peef8TujJx0FggAmFUPFbDgzOadQvian3H6LjfHMkcyBrunndSg6ssn5QwR6tw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kubik.pl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797600476;
	bh=Cn8Ds45Eevzjw87lKMuaVtwr5jyiWMCeU0fsG1y4QGU=;
	h=Date:In-Reply-To:References:To:Cc:From:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zUpXcJ7JFTHi4Yio1LXm+RfdDftFp7Wo7r3L5ClXIDZ/j6W1s/SM5uFZ49+6Fh4TK
	 q9f9qd3lsdjJkKrzEMdKqDWFl58IP1iyvS5g7kM3UNByaCK+2n0Juhquxne9UFALrA
	 opufg8ErBw2skrjttS2zQ0yAK7161zbnWFOkfCIQN4609B39pKRNbk76OuCelj08E/
	 SWECHwkmXrNqihEsn38khy5GdUwKQVuX2rwJmAtNyNTwvpP5/Vgd950UW+oVy3UdcO
	 cWeF3nIHa5QogcGmiPejRpaZqocvEjFybx4lF33vs8RBwD0tnYytMg0hZmXja8QAbo
	 YY7Wjs90EVBBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BE2381F55;
	Fri, 18 Dec 2026 13:27:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A9A2A2B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:19:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9AC9582214
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:19:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cVrVVhW80lDU for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 10:19:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F5E282048
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=213.239.133.39
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.239.133.39;
 helo=mail-e618.seohost-mail.eu; envelope-from=piotr@kubik.pl;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kubik.pl
Received: from mail-e618.seohost-mail.eu (mail-e618.seohost-mail.eu
 [213.239.133.39])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0F5E282048
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:19:52 +0000 (UTC)
Received: from static-46-238-236-132.awacom.net ([46.238.236.132]
 helo=[192.168.8.166]) by h84.seohost.pl with esmtpa (Exim 4.99.5)
 (envelope-from <piotr@kubik.pl>) id 1xeV42-00000002XGB-0rMM;
 Fri, 18 Dec 2026 11:19:50 +0100
Message-ID: <c36f6e51-a044-4a5c-bbfe-63d132bcf745@kubik.pl>
Date: Fri, 18 Dec 2026 11:19:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
In-Reply-To: <20261128074801.11306-4-aristo.chen@canonical.com>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261128074801.11306-4-aristo.chen@canonical.com>
To: Aristo Chen <aristo.chen@canonical.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
From: Piotr Kubik <piotr@kubik.pl>
Subject: Re: [PATCH v1 3/4] cmd: pstore: decompress the dump records
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: piotr@kubik.pl
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:27:52 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aristo,

On Sat, Nov 28, 2026, Aristo Chen wrote:
> Nothing in a record tells which algorithm it
> was compressed with: as in Linux 6.6 and later, a record that inflates
> without error is taken for a deflate one.

Data that is not deflate inflates without an error more often than one
would expect. With Python's zlib, about 1 in 200 blocks of random data
(64 bytes to 8 KiB) inflates as raw deflate to a clean end of stream.
A record from a 6.5 or older kernel that was set to compress with lzo,what fo
lz4 or zstd can do the same. pstore display then prints garbage,
and pstore save writes it as dmesg-ramoops-<n>, 
in place of the .enc.z file that can still be decoded on a PC.

pstore_dump() in Linux starts the text of every dump with
"%s#%d Part%u\n" (for example "Panic#1 Part1"), in all versions since
pstore was added. Checking for that line after the inflate costs little
and removes the false positives. I did it this way in a series that
duplicated yours (I had missed it, sorry):

https://lists.u-boot-project.org/pipermail/u-boot/2026-December/644069.html

see pstore_is_dump() there. Feel free to take it.

On the arm64 sandbox timeout that Tom reported: I think it is the
amount of text, not the decompression. I ran sandbox in the arm64 CI
image (noble-20261110.1-24Nov2026) under qemu-user, so the times are
slower than on the CI runner, but the ratios hold:

  plain record, 11.5 KiB of text      22.0 s
  same text, compressed               22.0 s
  12 KiB inflated, then not printed    0.8 s
  boot and poweroff only               0.8 s

On x86_64 each of these takes 0.15 s. So the inflate is fast and the
time goes into putc() of the text. test_pstore_compressed_dump prints
about 24 KiB with a single "pstore display dump" (records 0 and 1 with
6 KiB each, record 3 with 12 KiB), which goes past the 30 s command
timeout of test.py; the run stops in that test on my side too, while
the 12 tests before it pass. Shorter texts, or a check of each record
with "pstore display dump <n>", should keep it within the limit. I did
not look into why the console is that slow on arm64 sandbox.

Your series passes all 14 pstore tests on x86_64 sandbox, also with
ASAN and with -fsanitize=undefined (no report from pstore or zlib).

/Piotr
