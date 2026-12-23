Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60164606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uql70J20;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=eqfufh09
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A9B860B1A;
	Wed, 23 Dec 2026 23:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ag1okCdWSGiU; Wed, 23 Dec 2026 23:27:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B6FE2608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798068422;
	b=VS1EufRmTTRh8ntPNZFJECRtgf1WurFLt/1njy8hvmSj73ZykASsEdSpxAiy9qbvIYcb
	 uDLHUy0K+N9wUZsKa0JOvaw9I3Q3A3GTwV5w1ZtBnNW5GOYqjbcoWMvNWYLV6Gs2y3Cs3
	 Cv7cXrpSws3JZx9GpXCAXNkYbtBQ5uS8NOr3g+TSMBWrF4lPCt0xt7dOED0gP2CaFNGJm
	 2CQFNJsnl2PksLB/gCvuUj9cEcCPJVKXfGKPWCktoQT1Na3MGzHqsm4MFz/yNP02boXYb
	 2e0o8ndxFBSOhReBQ+ORp8Vrf9+YNz1NQvSctko/FSHGwYkT4Wjw7jcDzZa6P2U54Bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798068422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=hC5lfWMGo89Wm08je3pOsCaa0KIA6YeeMfyUYCEUEtQ=;
	b=hDgVF+qJkKFe34tV4Afh9ieqUHmJ5XQSiRbSIm/T/k8tQnVxqj3RFL/GijiLJE/ELiu1
	 FMquVSkGv5Z8uKVyKbbeRg1iELEfgI5eNlS33ip3C/uR2WVo7OCuWdzrtDNXXGtP08fQa
	 E24ljkjfiwfjB0FFp2cb6WfJSOUoS6OE7yxyTK+ALfngO3JfjeJZ6o5MJ3sAWWyLN56Ig
	 ldJhvvXE3MyV73cNhRH6zi1OzRumZvNTNrdM+VAF30iqD1Tzy6Rxv2OTS/X55dIldN+RO
	 DJbUFevZnFkEEwCEAjoYiDTK9ah2KE42jtJrn6CZNdxuM0vFcbaHUacV4W8AUgAY3SA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798068422;
	bh=hC5lfWMGo89Wm08je3pOsCaa0KIA6YeeMfyUYCEUEtQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uql70J20qQrvlhIJ3ArkiJmu5maDClBNbYvEYy+NK9IUvvv/1a2kQ7tJZjONoc15M
	 2FmtcW0GFdh+sHkKlf9giRHgDWWjsvE5xoxbIm6gst8ZEcdX2Cj67y0zawpouMBhIR
	 A7n3BvR2hLuMzuMgrXhxrSdN4tSBnazSN9Y2tKB/N0sk3Jq1ux9jX9s1k7TM6gLcfg
	 YvAZLdgLX/BhG51sHrATQY5yyZM2GJYZrn1SU7bEwo7M/JcFz8BichZNtF/xTnSGUJ
	 fednBeFgjYNIr7t3MXyXzDiAjNFtf3yb+uUVd4NQmtmZ6au+iXWrz807bi0csZbGkl
	 Hud1Mwgh64n2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6FE2608F0;
	Wed, 23 Dec 2026 23:27:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A23EA22D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:27:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9389A400FF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:27:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LXwrPwQI6jfw for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:27:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D9BFE4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=eqfufh09
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D9BFE4008F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:26:59 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-486f013db83so871634fac.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798068418; x=1798673218;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hC5lfWMGo89Wm08je3pOsCaa0KIA6YeeMfyUYCEUEtQ=;
 b=eqfufh097uSp1nTQiZlUshCeB0c6U0AqkasXGw5bNTx7MFzpqKVId69lmEcLK6Bph8
 sD750jJLnCNjCqHi+hpXRpx6ylNl7GMVYRJWeZZaiHcBNXUSeg80QUdwL1PVeWJd40z4
 KAYg/8iPFql/5iSrxcApxImLirN4Vs3iixEnE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798068418; x=1798673218;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hC5lfWMGo89Wm08je3pOsCaa0KIA6YeeMfyUYCEUEtQ=;
 b=1lBcz6qJogRhMuexH6ouR6ioO9jduCjKb9uQLDd5Bg9KEnr07KT3sIqXsiArXcnmHq
 qK3+ACjmfVpe0aqmyaGqRzQUUoCC+tobFhnvQaj31uqMVu+TIiqaXaxNjSix5Y/y0/Od
 pc4ZXPMPcTgxF6lLZ8G5qSgX3b2E9KXCt8mywQxoUqJbFIVqCC4N+xdMsE8tbyjIJA3K
 NZWUtrjXd4CYbcJdni4/lh4QBfKl4yNNsD1j55Q9/a2y2WMOfvYzUvFU2UYagkrqT4J7
 LL9YE6CsNOhr1aEOZNJJT44MmGAzFyGRcXNsWWVOHu5MSrn9ahUDsL0eUVKqno2we3Nd
 k3yw==
X-Gm-Message-State: AB4q+uG+hJaXrkShDgQeFqL/lr29pkRb7XBlfuj9MObhD3eVNQIRcVOi
 TwkWD6PeaBCQwRW4pUSOgk7GFHl6x0qsf2//lhwwwFDp9ESEICWaeuVLF2knSGD7y2o=
X-Gm-Gg: AZFdTZcTsy2JiEO5AB+/ZMOXf3mxaKK2v9lHQMtVHFkIaT8ZAdaxRE1wmB1XHcPiIKW
 CPB8ivWZ9u9TfNwp0rzjTqwWIlKTNZMNj0IdN42eHESCUMWxU/mcp9OaRoFt6Rff3CFsP7ZzpuO
 ra3QXNZAJV5wYTvull7083FJlfqFpGCSAgxpZLgqOEBDrHOjSLz6KgQaj6ZLYbwPgyJ/2bNXdxe
 fkF5CoWECfqu1El9E4loDYfJJ1qRghVPT6r+onKX6n1KByHpJbGkEKniC8PON52l9oxHHQ3QMQE
 bevrpzEcDDUG5d2751qB+BZi1yerdlFRZjLlBM2QKDFPPJug6N6AEiF+FKVx7PBs1vADKHBXIN4
 CJ26Zace/0kURVk0DCcRi37KAQgUvd7eaR6VArepFFSqHYdr99CdcNr3Pnh2TyGBDUyS7FMTzul
 CMgEOSiy9MpBN7mZr0Fw4TRiofGPfRDN7kdCqO7lPxXWASNBfCwYGg//AkeD9S9MJfHqbRDq2M7
 YyEfX8qKztr4iUYXrq35xSvyeUgLuUG8cHyNRtos4vAIZqCSzc7PzM0pv/R2Z52qxFVtuRZCQk6
 +v/KSp9q1SIuQPAcsMmnlvL+35GuNSPMd7FmGCGQGYIhiAztwQ84LmGBprXDDKxFDwIwKqXOKPD
 eH9St//cn4OvVwqy+SHt0EFni70tfCeuyXGbnx0rpWTa4Xxcy4cPJ7ks7EWSMs4xsYpuYqBMeTC
 Td9vSm+5iYEhVw/8ziQwMex8ONWCenzGxTV5hGj0hmXhhH4x9YJFg=
X-Received: by 2002:a05:6871:5d17:b0:509:22c2:b545 with SMTP id
 586e51a60fabf-51a72c7e24bmr5895735fac.7.1798068418589; 
 Wed, 23 Dec 2026 15:26:58 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512097ae65asm13724289fac.6.2026.12.23.15.26.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:26:58 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, michal.simek@amd.com, 
 Pranav Tilak <pranav.vinaytilak@amd.com>
Cc: git@amd.com, padmarao.begari@amd.com, Randolph Sapp <rs@ti.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 David Lechner <dlechner@baylibre.com>, Jonas Karlman <jonas@kwiboo.se>
In-Reply-To: <20261207043253.254780-1-pranav.vinaytilak@amd.com>
References: <20261207043253.254780-1-pranav.vinaytilak@amd.com>
Subject: Re: [PATCH] boot: image-fdt: Skip FDT regions that are already
 reserved
Message-Id: <179806841729.1633274.15581420741556384353.b4-ty@konsulko.com>
Date: Wed, 23 Dec 2026 17:26:57 -0600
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

On Mon, 07 Dec 2026 10:02:31 +0530, Pranav Tilak wrote:

> lmb_init() already reserves the memory regions described by the control
> FDT. When booti or bootm is invoked with $fdtcontroladdr, the same FDT
> is processed again and its regions are reserved a second time. This
> causes lmb_alloc_mem() to return -EEXIST, and an error is printed for
> every region.
> 
> Add lmb_is_range_fully_reserved(), which returns true when one
> reserved region covers the whole range and has exactly the given
> flags, and use it to skip a region that is already reserved.
> A different FDT still replaces the previous reservations, while
> genuine reservation conflicts continue to be reported as errors.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] boot: image-fdt: Skip FDT regions that are already reserved
      (no commit info)
-- 
Tom


