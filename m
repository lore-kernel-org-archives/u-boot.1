Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111BF606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 20:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tCE5pYKt;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=PKVRLohm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2FA550B19;
	Wed,  2 Dec 2026 20:52:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yDVQ9Q0WAACt; Wed,  2 Dec 2026 20:52:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1873E50AED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796244728;
	b=s+OnS+jnLcV0y7OW1E7TXUK61DArqA8J0VVmGKLhqk4IUzDoyT6SkWuPNXXtO9yHZCka
	 F8jiJ5/BNPs6V9ZdDAkm7MjBm/Nj6DlTHBkCRFbuJwDFYRjBu5HIbcqGxIjB3totITxAg
	 JnPNeY9asJdxcnB5BO5aWe/AlQ07gioRaC2pQn1UoQTEul2P1Jrv81NhP8g0L6axUsGYw
	 gvxxGaAMsvyXTTb6ma12VIyPikPcwSSusVOGUUPurszz9812Ktt6gQAYkeMp2StVrCK6Q
	 cCU9dyli3pXXzFY8ggEe/gTP4I7aoRIiveMTb23FIjpvTIAGfux932mKhg2uzcgBi8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796244728;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HIiTAfOJtBoF5XgTq2kp8U1J1YOGd4+m0ApyMOcJSP0=;
	b=pPOI9b1bBLuDzLQZK7aGUD/zNjZaRwNjx+ILmT8dWU3tw/vCb1gHvhndJOtwideaxMWG
	 0PcU5vgPk6yrLZ+pxZRKhHajLVGmhd3e/UzjDtnAXiBpL8+btcUvrmWUVLJ9QzFCafgww
	 YktxCD+rmL68qPYG16a6sAhUHkL9qUNdWnerRXxgF5fIuVPTF+9n16pvm9ZVqqG+aJcbM
	 f5w2L9MLrdyUSP4VI+VYGVp17ibdWOrPOUof49KpaE/qfQq+2pyhq2ckRdYRiwpyo6ZYZ
	 z12VxygYCQcE/13jCwa2zrCcEZKZ1hCRA1Z4IRNjG14dVSs9ZA1FHwR8y4p2efSIiKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796244728;
	bh=HIiTAfOJtBoF5XgTq2kp8U1J1YOGd4+m0ApyMOcJSP0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tCE5pYKtq5sSRW3ZtxjZR0wDTLz+BtQvSZQ1aH4HGTSG0Ro+rZa9ZExRUeeC0yOLH
	 9p2eAmvTr8aAfNECRGu+2NmTPvJtHunAtTx2yuQgPZO13+bA7SVMu6DwKHtTmkJIBn
	 PCmuAqOvrTaLWb+MgYoNzFixqUNolJGSCEgYy/UDyAWA7W/xDC/jtVafh5tr+AfF8p
	 l6j/vHLywnibWwAdt+yZ6zxlmyemzMcmDmShHXeukq+j/yU65ipeMtaoHojuU2sMzM
	 mFWKqFsQN5hRnF9H5YL73cNfqN7Q2BpdaOO1re2mgdImdHoIewvlpgz0XePGl6DxXx
	 oFViodAuA13Sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1873E50AED;
	Wed,  2 Dec 2026 20:52:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DB3E839B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:52:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C0A386FE3B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:52:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MOT9yIkkh3gT for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 20:52:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D79DE6FE3A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=PKVRLohm
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D79DE6FE3A
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:52:05 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-6df7f544919so7887551eaf.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 12:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796244724; x=1796849524;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HIiTAfOJtBoF5XgTq2kp8U1J1YOGd4+m0ApyMOcJSP0=;
 b=PKVRLohm2HDxQm4fzYDQfdcp3y/GtVeQF+twb/lXWIViUbbAEIZ5J/avSaBwEqEAt1
 muobUbjLI1adtO8OVIzotCRWS/BMrhLYn+soSpdjSfnYSnqyz0cn1rKIMVSts0RIt5wS
 cO+mvRuAesWU5SkJET7OkTN2FrYOZY326HdP4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244724; x=1796849524;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HIiTAfOJtBoF5XgTq2kp8U1J1YOGd4+m0ApyMOcJSP0=;
 b=WtA2qLo0Y0HxnqT7rFJJfgZ1aJ4hH8TZ1pTlthCjkOUMv0EwM8fmO7QkGBW+eQZh8/
 jRDlC8LaszP8/YIGUc6edeqClpd+X+hHHJXU/44282cOdMEWgbt5ilaPR1cBAElgGMJp
 xCb/4XEp608U8BgTtIW613POkfB9hHbcwzgrSa0kzjrkjphnxGHqVY/FYy7xMCh62ADP
 xJUHv2ATZ6SQfG5o+kMwNNQoryZ0mC6ZajTpvL7f2pvwVzqSkCa3evwh9oytZ64X4AF1
 /lYyIjmTmxq8lybY0aFN2eLRAdFivTQZ7MuMs8Y59kJFofcp315UxltXhoBtDcMKPqOX
 GDvg==
X-Gm-Message-State: APuU4Z/M9JkbR1Ft3oLXLQ4QFW75y/LE5h6g7OuV9iJclUuLDcWaQzEq
 4bXGj+tnBurie3ySGaRjeMUPJ+f5mx9M7O8FYcZljJbZbULJbP2BZiYse6MUPVnrsjmHxZBxCEQ
 H8mouOkGCHKCz
X-Gm-Gg: AZFdTZeBtqTeg22aATNNuhmkO9BjQkCYfT3ryQJ8F9yds6E6jUbHxVJ5l1AW51/Xt2w
 PEvUJQHTAuFdFyDw1BnAo8sveFPhDurJH96psSHrv898E4CwmV7YzcKZURAalHLGSRMJT8vVvid
 TtzaU4B/rxEujzBn2DKEeKCtKL0PQe3XPsVVjv22maMINs+uMM0uO+BhZ068YgQAXIB2MMTK7Ph
 vJ64jP9fW8odC0F5ymhkqcsfeXBhf27lPZMcnK048OlS14h1aE6bzjcAwkr5atmF2WIwI8IR8kp
 lnJWFCxCfQ9FHp099feaMZurY042PlqS0pPR8Sbckv0IwdB8Ps+ughOHaW6yQWZKQ7ajMcZzi2X
 q+8Eje3+r5zp/mW3a29ZNXZmB9qK1w9X1iYQlWEqwrrkcLRQ16OLvgu3vT1lr3gsD7VPWe+9ozE
 De2YNQcqPXsFLbHuYitOH5CxDemK2N5O6b/N4IWQlobAumkPEGt1KAu685/sL97fYt1xUhemjun
 jtmwB8teMe0UJ3u4BQ8K9pb9x6nfjj6VvhFYYxkx2DuNwt/tf/XGCvc8e90hEJ0xZo0aYFatcqF
 XYrxREFDEV4/GH4tk8+uggJ3WFfZD+foCB5MA78Vi4jvgU4sy5AzZrp88A05kY8bWUU5BUm1qpb
 mE9wsII16JfQ/qW9rcKkyffT88NVuCTZOqyjsyOHRkXbaPRtQxCObRfNVmgYA+qG8sZ1o+lRZhM
 U+TC5KV11QBHWJMub/GQM8ozx+KQT+ag==
X-Received: by 2002:a05:6820:520c:b0:716:adb7:3f57 with SMTP id
 006d021491bc7-71b395ad85dmr30215772eaf.86.1796244724289; 
 Wed, 02 Dec 2026 12:52:04 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168c1bc5sm28761977a34.6.2026.12.02.12.52.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:52:03 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
In-Reply-To: <85939ff4-15f1-42c1-9ecf-b7f861c99d3d@arm.com>
References: <85939ff4-15f1-42c1-9ecf-b7f861c99d3d@arm.com>
Subject: Re: Please pull net-next-20261201
Message-Id: <179624472356.1492653.5035231740317547139.b4-ty@konsulko.com>
Date: Wed, 02 Dec 2026 14:52:03 -0600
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 16:30:10 +0100, Jerome Forissier wrote:

> The following changes since commit 8e939402ab242b02e50cea8b98c51cb4c51546fc:
> 
>   Merge tag 'u-boot-imx-next-20261125' of https://git.u-boot-project.org/u-boot/custodians/u-boot-imx into next (2026-11-25 14:52:00 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-next-20261201
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


