Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA1A606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wz/aNy1d;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=sr2TZhKy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 646CB40433;
	Mon, 21 Dec 2026 21:19:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kQ3Nf9nuK2XV; Mon, 21 Dec 2026 21:19:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B1B89403DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797887946;
	b=C6DVdGQkbL3oEtJMjFyDM4NGQCG3mXLU25/pA7nNuC3t4mQvkAz73a5q8VeAxnH+y01+
	 VUO17XMJfSXl2E5E0/PpGkBUCChFfqbE9tUw/+KKoFbg3RWfAFq9nF9Ut7fvHhZ5zgRwE
	 5MjCJEpkoBcMfJQCq+Hu+XoqxwjH5FHGOjKwM2BSgI4strGwIRmI8oMGVc7s3gKW0/mCA
	 mRoYQWIXCfUU3/ENNEd9K/FPUhzOFbYDcwvdqGyiwHKu6kgfRpmiks3YDfpHgD1VmiGMD
	 Y6vC075aEe0o4ThDJ9TwnE/y+SvZf9cFI9m+Jov/i1RiUc3ns2Cu3+nGXnl+JXAj8xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797887946;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=nZ/64bqE/V/DREQJJcPiqdNek80UxK5nXF0Qv/C3+eU=;
	b=JMLfjseocooqL1NDoy7Dvat3wjpaEyaq1JJHawKlWzey2c6nya2qxblg/59/N2xggh4C
	 9Wnpv1R/4aHNwtkXfa/qDQ9gG6ZkNd+eJ2VhFgqvzTbIFCyJYe/VAm0/hnXYmHNWjx2AM
	 4bMBoeLdlTVb6MFBZoDOhxCpL91snJx2CX3Q1/YufMgd09hFxVgmcuP77oAx/rhzsNDZt
	 s0HMs5+c078c1jZ5tzfIrcI+lfcV71uzum9cZvnZ1gEfmJNVSsxLa4XycDSYEwwhXN1Vh
	 9sY2cJ9I6GPVrS0Bltwbpz4VsfGl2bgyVegpyx9EOzis+qKjshwNRMTq5dKOkm0yb2A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=sr2TZhKy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797887946;
	bh=nZ/64bqE/V/DREQJJcPiqdNek80UxK5nXF0Qv/C3+eU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wz/aNy1dZyh07P0EVcb3Jrke2VBQhAEBhbnJsP4iQceEYbXRUszNhFAhFsrm/O+yH
	 +1SzORNnwGKHp44JSuaWM0+8veSPuYTHnTeK0D8Qg9cPeL/VTXD/Pq25yMELHgnXuN
	 O+Us4aLiGSQBy6TFYsAXy/Ff25OAtCNGPcxOWtBM7bPqi6LneP/XQjqKP+tw476lXw
	 H7+9tFSZIz2pgfqVNcQ2FD2dnYyM3pvqXk5kRWhuc4gtgeMtbR9GVoRtoqLC7kjxIA
	 BBREYHEKA51Gk/4GNk21TY5Ojy4WgoxeEEpSuA8WhCD1NDBIkngTBenXEYJRWPbUeL
	 SbZJgGZraZuTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1B89403DE;
	Mon, 21 Dec 2026 21:19:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 281AB330
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:19:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 19C93403DE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PVQL2TTGRRpd for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 21:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 59C21403B3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=sr2TZhKy
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 59C21403B3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:18:58 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-86649c37069so104208a34.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797887938; x=1798492738;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nZ/64bqE/V/DREQJJcPiqdNek80UxK5nXF0Qv/C3+eU=;
 b=sr2TZhKyIk9Xjhq8U6wmj71U4gkA0G3Oz9RLq01kMSccUMv1uRrouQq/Bdxkq3mpaz
 CYj2JqklAaoaCqeby9DuE1zA8dI8r859IP6P9lPABGER0NhZ0ttdY78+NzXfN5krnmx0
 hCJZPBFZ2iyXRe3nNjlXI9aaMl3DOD3UXp7Yc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797887938; x=1798492738;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nZ/64bqE/V/DREQJJcPiqdNek80UxK5nXF0Qv/C3+eU=;
 b=bn7XcbcZe/+E1KEkDcXA3EFemwmFhs2Pm+aYKA6yuFB6Q1iFZDHIv/MbXxR+J7V0Rx
 PVbHzRhhBOChyrPAolb3pC9MS8RMQ8lSn65MCGsV5qLEPFe1eGxTv5GUwdLqsuTZfOPR
 Z1BoJ5zIp9UvTWOTY4o3Dg+Wm6sDjzKLLKRt3DCV+vIYt4tNhjkHDMgGetx844nbhn+b
 wzTAFqnTHmw+udNsyEntmhj/060dv3wi1RXDCivX9XNU/NsDnlCsbUktP8na3Hzuu43R
 lb7mX/Ygr0cxyoWEAWa9iiWICJDcQIloS+erLPcpXGQEvjUB66+2Q1XjnoYZXJN04GRB
 wjLw==
X-Gm-Message-State: AB4q+uF9wNfaKBnyAWD34CF1BGpEKJOEn1JCqaFZwpe0EhMrCyRdG0V3
 rK8JtN6/b6H9X146z7fk+BEta2iDgi3CHSFsAcVv5UEm6FIkqW8fWC0uh7jLFseWqRx5nHl3Fn9
 XfLVCvXslsg==
X-Gm-Gg: AZFdTZdDtZeOW+iTrHRt7R06+FzMFY9w3sGaS/RJJHlsyU8nSaJmyYD7KaBw6GTIRRW
 Op2H9NO2x8nDHUjB7m6+gjIj2XpEB6Q/QZaJfPZfUYCaXKOZdwpC2wkdG7mZAnisLNZwc8KrBEP
 9MJDLkwkSnVWEAuPSugleZf4OULhe/zwrOPqMEfwMrN9HRfCPGMmX9QySpeAXCRYMM0P/P+BcIO
 nEgpD3S8L9fOyf+I+FiSAc8zDOLgHkYxA5ZNxnIPUnNjSIYNCHJxSRu10wNOTCm3Yl6fabJjmN2
 I8A0T+acHlNgS+/NdFEM/vOzQUsIiNmrpR5O93a4LpWZlo2i/6YdOsDDSRXLeULnZYXb2mCoAwb
 stU3KifGtR1+cCAGlhJYKkU7A8n/WopIquEblHbu5CP2glB8qvqOMNBFQ9qJ8jJ34tUj5ID3YuS
 gwPSx889YRA8LdSi/wBCdsJH9ICD3czitkp+68sOwNRwzRqksuoqP393HdBOkpT3i/oZjU5Bk1i
 xIcGHzg++UKfEm1stv8IXZRk7/z+sToPv7mAjmX8ByC+rzR5E34fLkXyDGWODojIlN+xj0IiaQ/
 NWi1jSXVMiOR6bWeYMGf6Bjnrieb/g6oTzJQM2tQZ3OXrcEUpx714sztswRXpadot4KEbBw0162
 d4bWSbyQgTBhq9ToVlRF6xBrPtLLZKCmZ4tVgINDpwVBI0R8Tb7AO++XPK2SFEKJrhTqSx3nULM
 TRIqXfcUNUzLm8mrIJnBEycppDJWwa+VXeabqbfJqfCtY+TGrvaus=
X-Received: by 2002:a05:6830:2e12:b0:829:79df:f84a with SMTP id
 46e09a7af769-8664ba6af0bmr7434165a34.10.1797887938024; 
 Mon, 21 Dec 2026 13:18:58 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-866802b66b6sm296999a34.16.2026.12.21.13.18.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 13:18:57 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <77816a52-08ed-48a0-958d-a7755f631c1b@linaro.org>
References: <77816a52-08ed-48a0-958d-a7755f631c1b@linaro.org>
Subject: Re: [GIT PULL] Please pull u-boot-pci-next-20261221
Message-Id: <179788793753.1862870.2806914012925135886.b4-ty@konsulko.com>
Date: Mon, 21 Dec 2026 15:18:57 -0600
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

On Mon, 21 Dec 2026 15:44:35 +0100, Neil Armstrong wrote:

> Here's a set of PCI changed added a new Controller for Nuvoton, new features
> for the Qualcomm controller and fixing some corner case issues on PCI implementation.
> 
> Thanks,
> Neil
> 
> The following changes since commit 6851b31c76c8ba6ff148f59bf53ce1642ef95987:
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


