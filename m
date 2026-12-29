Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C259B606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z7XNRaQk;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=gitrMdjK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F3C360680;
	Thu, 31 Dec 2026 03:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lKY3NFn1fEUo; Thu, 31 Dec 2026 03:54:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C6AC160707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689281;
	b=rU2Hm0zj24wpYgoKJFJVc+HL5Oty8elNLW1kMJDsOaC9n91qiQJYGeXttwKcVw7bdQ//
	 PDRZ01v+KQb2YIKRmlHrSrOXGXaeXB2w0nfkiAl3dErvDWsgOTMzQGo8EpVVbT8oMkKS7
	 7LAexE3z8/+6vYhJgrAht+b8chOrecMSxbEje2ridXrEp7wlH7mfW6jgQGcfNrHdqhx/h
	 KDXDCWOVKqYe5CEgsMOSMW/VwXJaYOPu7DXtFip4VH6dhxo3n2PWbWeRM5byNvmLZCSaP
	 6jqAkEq6pakRpxTAqL5Lals9HrK2+oNcD75aLo41f4fuUOG3IPrSKshMdpqzo+nkwKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689281;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MlQSNZUUG0smdhg0OCmwVNgrbD0a3BfRDWMlUUUHSeQ=;
	b=VqwKYZZdauTFI7vgxYkWBDok9RgaLD/CjRR15u0WyVa81Sl8TH5vFLSCgmlHJrqiQofC
	 7Gth92PPvcMKYxTRdlXwiOeV8HR+FAwX/Szgcn2HH7h+a2KMzxejp9GgjgeJTDckVFDnN
	 mfyYFgQfWr3FWmhUap8FrCAyg7r22gh8Y0hYAax2JhC6Q/CTK2vhmdjMyT6nJ2gcVsKcx
	 eUDcZClkbvL5KbY2Qhb3qG6C1dSCGfO57qjtMcpNWJgaK+d0yq5jx1BbQXJ9U1y9v7UwV
	 QtfWByva2a1SZY77N70wUZGM040tIKF+N1pcHIlixUR3qXtD6L9h3XhYRtXf4dazyKQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689281;
	bh=MlQSNZUUG0smdhg0OCmwVNgrbD0a3BfRDWMlUUUHSeQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z7XNRaQk5UaLbJCphRsQFM04OWhIMft9Y/RL6HjfVAZZ2aDsWR3UNt9H252z+JBf4
	 On3rvncXQ1ral2yeRAMfxOFc1IwGXNBlTVYKP4cHQEAXh+Y3elEdd4mJqnkWeh02pk
	 0e4bdr1KV5v8HCZFpLYxxjuFqcddSqVgOA5zIZtpp1BCrF1PZj4d7I68ff7Ftm+1s8
	 RbedIPtgpssdV1AXukx6RiSVnIpOz7YdXsh8BWxvLT0Zrf7CcF7gEG6heSDp+vHH8e
	 +jqS89Ev88LL5GLG0m0McB55c7axz1pDC+49bEDiRo+GmaQ0Lnx7AVjx+Q0Xhmygfa
	 77nYojgjQ1tSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C6AC160707;
	Thu, 31 Dec 2026 03:54:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BF1E5D7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AFC03405A4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CPR7bVPsZO4S for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 815D74051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=gitrMdjK
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 815D74051A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:37 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4k0CkL4RNBzKnV8;
 Thu, 31 Dec 2026 04:54:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689274;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=MlQSNZUUG0smdhg0OCmwVNgrbD0a3BfRDWMlUUUHSeQ=;
 b=gitrMdjK4B/eN7FXuWexFp4shbyqFTBtmzaEGX8EIQQoaCTa08yZc7fHN7iJVeKoSLqfpL
 bYFTCCVZGY/MNMqd4T0ueWFCtEqoxiduahsINdQw3W+EqmlP4RNLbH45GvCKjGvoFi6KWb
 pu00LPlEhRHQbLEPj6mvOSzI4Q2wylz26+jKEl6QYs69gHvttOzSBmOhFhR6GqrnN/hjwh
 YvrM/lbraEibV6saDRchnnJy1kHJBh3YwGe7ZeRO0uZ55x/311AEosUOkeOCrTpibDtYK7
 p/amBQbIKGeGSN+RVRKTl65s1C42rnP6Sw5iiS5ilJEH2+HTqIYjRRb2aLSZPw==
Message-ID: <6901f5df-8ad9-40de-80a1-3e3f9f6f201d@mailbox.org>
Date: Tue, 29 Dec 2026 23:06:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/14] env: flash: Split env_flash_load() between
 redundant and plain parts
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-1-e055d9382a80@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-1-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 4896ce46b78a4c918bd
X-MBO-RS-META: d1q7jhig9iaq7jit4799q7yqaigcw7fs
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:26 PM, Clément Le Goffic wrote:
> From: Marek Vasut <marek.vasut+renesas@mailbox.org>
> 
> Instead of large ifdef in env_flash_load(), create two instances of
> env_flash_load() and place them into the larger global ifdef which
> selects between redundant and plain environment parts of the file.
> This is a code consistency change, not a functional change.
> 
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> [Clément: Fix the coding style that checkpatch.pl reports]
What changed?
