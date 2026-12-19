Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC219606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 22:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SqYxEf17;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=X2sbR+G8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 317C28129D;
	Sat, 19 Dec 2026 22:15:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QojotyqSMOj2; Sat, 19 Dec 2026 22:15:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 89CD381297
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797718500;
	b=cmy3hHu0/VyL1AswgjujCFLwmK8Gr1azl808mDH5bDL0XavP8xsRohRt7/IldfTCUJGt
	 aT9Erv7qZxhVE47s9i6qkMYuCvAZNYIWUE4X9w0dUQtJESw5avL4W5BylPyfox/k7FU6Z
	 ZCIjaWXwhazokTMQnSJikpf1CJaMfsvYUEncX9TyvMfiajAuD8ezJXEEe577I0LXYG66b
	 HMWs0Xq62KcrhghWBqn6wqPwiGOPkble5W7gGmrs4+mZ0LNh97qtVb1AuZfuayaoILMxv
	 pu7381X64kxv6e61qayrksQ+MK5Zht6ItKhNJIvSeYcTxfM9ctLUxKSKQWCkHOmaDuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718500;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=w0n9o4R0u+CWI967U5EuQNwaGf9tIyVnVl6IoWgHd6Q=;
	b=ISbhsWmmLr2O6YUL7O59OelNVdJWrbOk0LCbrnQe08wn9FQnH4pEpHpeoty1kr9x/5rZ
	 R9npQKRURqqrmzi3agL+QKHtfxJVDlQbZFfc8UTXajhNu0MRvpw9bXJcKae/8GH5xqE1u
	 BxVPalRBDxPw/vk127GJ9vfvwEEo+HqQ/adV0hsT5+Jp5I1s4ukQAJY/HedbClZGVfhUC
	 guiwyyb4KmKUL/l4IK5NLjU6jplg15vXVdQvtWMoKHLPBX+pZvoyoEmzarGkAngaCjezF
	 mMUyXEUCWkYRZn1USbIBLHI/aFlVFh5cOwdABi7C3VqO7+FHEH5w6yscGWQ9VL4LJBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=X2sbR+G8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797718500;
	bh=w0n9o4R0u+CWI967U5EuQNwaGf9tIyVnVl6IoWgHd6Q=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SqYxEf17JH3JPIKrAuPnsYh0NaU16XP0M1gcRa7/T/j3LqXc6Gyve/brtBTSABBXE
	 Q/vEeT6/Hwak43U1RidyzXtcF/IAFNf3hEY54fB7QzJu6bPzIkOBsyDe8fecZj4aV2
	 8ssiS1A0Ggq8J5bl4qp/v44kLEhFqZP8n0ADQcppkvxZNRVqoM4eUcZtXMIZT2LmJi
	 x2TMeRIwTyVVwxThRq2xrc7yPlC/SqMNSno3EYwzRAatnG8/c2x1fn+XMOVTST8JoM
	 L0ikQbIDiy+huDVunPjYH6VWXD+VZarW6o6F2WeroeMvxseeS558iAoG5RICCC6WYF
	 rcITdmJIcwlKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89CD381297;
	Sat, 19 Dec 2026 22:15:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 54CA91A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:14:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4606C81297
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:14:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QDO5gTGIUiJA for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 22:14:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 704DE81296
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=X2sbR+G8
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 704DE81296
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:14:57 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-8643d4fae53so1176604a34.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797718497; x=1798323297;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=w0n9o4R0u+CWI967U5EuQNwaGf9tIyVnVl6IoWgHd6Q=;
 b=X2sbR+G8AbuDwzf7wYG106KhPC/YksfmUAFNdE9a8tPg7yl52Pr1o1KTvitZGCeEhe
 nuYST8LtouCYV5+Cb0Z2sl+jQ2fBjOcLPKVlyR1SVAA6wzEt3+xzm6AbgC0sNK2gUe7v
 jXAkesehzLrNxNWnJSNUMS0cY6vawN8gzr6e8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797718497; x=1798323297;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=w0n9o4R0u+CWI967U5EuQNwaGf9tIyVnVl6IoWgHd6Q=;
 b=zmMT1hSGkMuu822dDDs1D4X+z35dRjd0s4GFg4+4eXjENoWzSuLQA7sHB19Z8KC9f+
 JIWIGSRLsGAsDs+mOMf7R7KIAmCfB/brjOjNVSV6jtxP6MlpJ8Lo0wDONSrjU3sPG908
 7vATfNSQ+uFApbGfFulz/JagdS51HcxZ+PdTqBC86geG8owq9u5iRtwIdJozDgAr8Dym
 DsspXziRu5pog2lznI9lDRaGhddUOwoTz/UisCIRGe0gy2VNdy8KeoSRGBPeiyUX6LgB
 sbtIWrYv9iJyLP3cGDYPTSzcfGmpwQZlwCXKvNKkGBmm9iq72vRpPx1ZWPalEcvsIUCy
 oJ/Q==
X-Gm-Message-State: AB4q+uEEn/2vdF+VYZbrVuiJdL08eL4rwM8LEQkmPXP0vdU1Ry16fKgW
 vs66an9DLCW9O6aRXLrFExqLtR6W9r3pknjve3mwupaOQmK3HISW4ixpskIZesOfSSZZisHh2fO
 i6OpPyhgxo0G2
X-Gm-Gg: AZFdTZfZ7pINmIcGmkelhgBFNha8UzCbqKthdcLZLlExoUJH+vXblAL6TTFTUlq/22O
 VDddFZ+7tlK968qhh1XqA4+yI5bhXY6N6NbPQJKBz4irDd7SUECwJLlW9nZ8uboonZVf8NQyLs2
 +asU22efAmLaLNO1tnIDnEZ3UvFAS0hIRwUaMTP7ffocDseDHBDh9kfLwgfUeUlH7jzj7oqxWHG
 QXmHo6sNH7Jiih3FSaXLlxED8B2CO0zsj5SnYxV6I3xbUfgs8fGU+LOwdy4hjeDbtefrCYeC/B5
 h3TkV7A43ZczVFgXAZc10HFjcvZ1dIZIsRF5BCmsoyBJRr4f7iLGzZNV03WYCpwboTYieOjskny
 XcUbkk2MWtOYV+fhSq+zzJSFi6m+BxrBfyXip41sSQVvdApSz43NjiIWzaiawR72PPVtRryK72U
 +n0S1olpG0zXh3ZyjMvej+opMVUPXTWb8deTXDHsqzNT5H2+8Vm4ZesSBXKQ/QjiQspvVWRZkaT
 JxATghJY0QFZUNtXCmrAaxxp4XJj+tHBSzJen1qaI8dbyDv7cCg/4ndc/6G7XWA8rbXGKdtAR43
 4hTPOp0agsIh2mokT4v5JyGZsg7X9pvfzUdRZ9AC5BOxZgMovA24IakUlrd01rqi6xv9nyqBxC0
 KyZ0IigwOFfKQHsGnKTQw1DY2+89gOk3phCi3H4c/RZw2T+okSjEOp0LDcW3+XzXbvZ5w6IXbi9
 Mwkm0CV1nX2N40C/KaY396AMDtTDO46Wwd5odHbo5tA4DvZ2Hkzm23f7mnyrsn+XtRydzrAFZ6u
 4c6
X-Received: by 2002:a05:6830:719c:b0:821:a094:b26d with SMTP id
 46e09a7af769-8664e5c8acfmr1773734a34.13.1797718497008; 
 Sat, 19 Dec 2026 14:14:57 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d21cd6fsm3014110a34.25.2026.12.19.14.14.56
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 14:14:56 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 0/2] Azure CI: Add and consistenly use "set -e"
Date: Sat, 19 Dec 2026 16:12:39 -0600
Message-ID: <20261219221453.2285884-1-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Hey all,

Recently a problem cropped up because while CI was showing as passing in
Azure, it was failing Gitlab and upon investigation, the build failed
but the job succeed in Azure. This is because jobs in Azure do not
default to "set -e" while Gitlab does. And, most Azure jobs had been
taking this in to account, but not all. This small series adds "set -e"
where missing, and then uses in a consistent location on jobs which did
not already do that.

-- 
Tom

