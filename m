Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24145606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TE2jqqLv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FJGSMpgC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E50BC605D0;
	Thu, 10 Dec 2026 16:42:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7UzdXmrsa6Q8; Thu, 10 Dec 2026 16:42:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 45FEC605D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920968;
	b=ojCBRW7urBLCWl8fQyzFSvgnA5lD3czZaRdl2ZFNLHG2d0OUxmdbfgkOCZ7q7vjCnN0B
	 62iJkcLEkB86kYnJHEMzniS4EhUAsQb66gHlRI/SyVqJ+QJ0BS79oZ3AbYwxeVQ3vBY8I
	 1+ibjRnKSBrL9LfafwXGs4lU14Z75h+tOORcB/lLGeaDJAyxyS6rtvIvbs4MifwJlUfKo
	 bQc6AOhIFjZJZWHW5R1fC80+0DXSLSsg3foTLAhQsJR3MGv8Ysk9nmVMcyfRxo4ZU4jeL
	 fadLTkQRxbpFa+xsCrGHGeA7/EAoZM3y7VlLPrrgrS1ec4PVOi7QVhpL2ey0mgHKYQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920968;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SqVKmFRDYdSrkjpktZ/JWwduSHurM4umxNq7MidqVcs=;
	b=r3ZxkVQhvF6ABzDnUwthP4mLU3o/mz0HoqywSt5fn/YppL7FE53whz2f0qQ1g5RHOpDw
	 LkRkylrBdXG42L3RvMskHez2WWBKu9zNhhZA4fOriSb7uhvyDlCKSYy8qEBCxU7wSVEIC
	 au4qfsSrYSoZLJvQ+pwCebGG4LF3lZ04WlCYjekqnV6VKoHls0qPiqk8VpBxyfiijqMaD
	 +wQP3pvkmFrBWC94OfSffa4gTHw/x+8C1EOLQ3/M599I3jAgLBvfQR3oM24GLZA1LjRsA
	 bc01jbcP0sddISOZZvHRS/CrMayXdciMS0xbAcY2BdJRnEwZ/CCpknuu1aDmsJpKHwA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796920968;
	bh=SqVKmFRDYdSrkjpktZ/JWwduSHurM4umxNq7MidqVcs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TE2jqqLvhJfItgSpWwTJcooNl6b+UrQ0bLcJGEhYcIZ8XAsq7fEWDPkM6WnxoXr9m
	 A5w9iFlEcc7ihOicpETWB6haStc/YTYLDVAbJvEUPvpJPu5J+H9Jry0WZjmVUgODV2
	 yE6+PPYM/6Be50o4TdJ8Z+qYiVtjzKXyDcPOy9KKh8XlyRy9D5K2pnPaXtJHHjvH19
	 UBDWPNZN9DhCnZSJCJzjEJkOvEt2wErKMpwgIf/XAPkIaeCDr9D70iIz633CJTdoNG
	 j42zbK7vrkq85Oafaw8zMAlHx6WzdHg6yUEPLXXdB0udHeRzVmHjvwqUflY/K5yv8p
	 y0b78VMFT5pIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45FEC605D3;
	Thu, 10 Dec 2026 16:42:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CFE1372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:42:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7EE2240C8B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:42:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CeUw_s0IWQI2 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:42:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A254F40C85
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=FJGSMpgC
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A254F40C85
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:42:44 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc22955e6cso312615e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796920963; x=1797525763;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SqVKmFRDYdSrkjpktZ/JWwduSHurM4umxNq7MidqVcs=;
 b=FJGSMpgCuQit6l9htm7I3x+Z1NbFIW944yS2nqsxhzaZJdrLlGsOPtKBkWh5fiI/Ry
 sdTqKAIHxBCbqsFDaEHvVjh+bjLdS+5rrc7c4quW4UMAyQpuD4QxSy8ct7kaN+Z39YDs
 N8zE8sfERMH7dJrZuPSJ+Sz6z2OlJH7MWYMmlcsg6WFid5CmYqCdik8WVNtd4waPcEez
 rqfjkRB9TlT/rOm5WOjOaZkNNSsW+rApCaRR4i+isTm76kWt1bjpma5jBQF0iDIdp01F
 rTbWTNAxD7RCkOK1vvOBCX5qdl1U73gv6DENqZKDJJAFOLCPv2FI0wAVBZYWPBRgDRF1
 A8Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796920963; x=1797525763;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SqVKmFRDYdSrkjpktZ/JWwduSHurM4umxNq7MidqVcs=;
 b=T3wqfVO5i6fykScCUmwd+BWqj0b3ujz52T4a+EDb1rkkbQIjgtNTTYf+DOwtOlmIZ3
 M1BT91ohfzTl/WvHbT05aulrGHj1djhdF0ToORPRAj3Y6DM0aEuPp/p5wcljNbQ+W2/M
 op7amfB/82mP1v099vuSL6n2r9w4ix8Ik0p7EeUzxEktteHwCTfMPKTkuKesdSdgGMwY
 Ob7PBd8ud26fM1VUesm6HSGjM5q55ThawidEWasYZeU/JSQ2dFVB5GIoByazlBscQyNN
 eAUUg6zBabDtvGWptjS5zrPboIHL9LS/dS4LWXsKYjZlYMYOiJ3Lm7B8hy5r5RjFGje4
 h+Fw==
X-Gm-Message-State: APuU4Z+JXONIMfpazI8y27Tkg9g6hbwuCG2KKllN6MqpUdoscDUM6JPf
 oQaCzBpQZzVH3K5GXURGrKo7/uDIQKuRKNGXbWtbC39h46V0SrdgWQML9QxcGFmnfNN5ioX13rz
 poH3z
X-Gm-Gg: AZFdTZf6EWXOk7W+nuMQnm5t9jmawjWFRv50fRv+Tog3s/rrP5x+bhoYvaT4qCHhlte
 BbIoJ65odIzJsyl9zvBAGyGle8rwBs3SkFVitcerbpwzB+ss//3QvYWrEieQaIlKtX4ntIhx79P
 0zeY3tyQeJBAupXqlPmin7hfjpv30NvtnCu/rkzpccnqgN8Wg4q7C6Xjs463w8MjlWL+Rds2a5w
 FnkVuAkDPaVXjDMHz/+zc+XGoVRsjCYfzj9C19UycsElXiBKbTnIN/03QZ03NGKuqWbqioyuMd2
 4pXkE9mAcAbu+c5oo7MWwmsCcZ/IP6iTCyMG+c9JDx5JfyNQKKtrEiJPM+MB2IHWbHXXRal5qn/
 USxVYZocBLHYmOhinqlYRtk8PyaVc0/qW9zA8KqgLeMRmdGjcKIzzpa9oMGhVnVXXJJGQ6lGLMK
 x7GvedYvccU6D/Aq6z3ZbDL7/bdeXBBt9zX91YPfnLXGmfeAhbkSslot7A58F5dM+e2FjadfkHp
 ZZpTr+++yigeWwKt9bBvNhbvjkgXiBhUyhCh/15jgLddZrs9LYIL2STGq55hQZq1zfPSshnX0Om
 /1tXFVoPVQCF1+tQk41OMa9npQRT3S1IP3fj103RFxSpYzxTwZpa2FWS6EzJR5os/RePHLgj
X-Received: by 2002:a05:600c:5007:b0:4bb:e1df:7a91 with SMTP id
 5b1f17b1804b1-4bc0eccb52fmr127727965e9.3.1796920962695; 
 Thu, 10 Dec 2026 08:42:42 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc26e64346sm1858475e9.0.2026.12.10.08.42.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:42:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/5] riscv: spacemit: k3: Add SPL initialization support
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>
In-Reply-To: <20261210-k3-ddr-v3-2-291af23695f7@pigmoral.tech>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
 <20261210-k3-ddr-v3-2-291af23695f7@pigmoral.tech>
Date: Thu, 10 Dec 2026 17:42:39 +0100
Message-Id: <179692095978.1713534.17729452131208719170.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920961; l=735;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=YucuRdrkTSPWidwknzoRLHm3MiCUObYaBTu42i+KiFc=;
 b=Jbmuy+rngU3Ze9/7nkV6HwkHgbyWIEPpJZxguMTPthvqkKRIqp9We0DT8LA4KVCou193rz+p3
 jFQ0xX5jdBDDhdyTcLuODWBEuInJjHRKeMYFDxWR3+d8W4PxMkxwg+P
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 19:31:05 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> Add the K3 CPU and board initialization needed to bring up DRAM in SPL,
> including early hart setup, M-mode timer configuration, EEPROM-based
> memory identification and integration with the RAM driver.
> 
> Enable dcache and icache in harts_early_init(), and enable snooping after
> dcache. With dcache disabled, the hart lottery's amoswap.w triggers a
> Store/AMO access fault on K3. With snooping disabled, SPL has been observed
> to encounter a Load access fault during early initialization.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
