Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78DE606A327
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qaYMJEvX;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WLXqZ75z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D193260EC2;
	Wed, 16 Dec 2026 12:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NGjVNK4-utdp; Wed, 16 Dec 2026 12:31:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 245E560E8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424274;
	b=tKl7v+2gwf8rmY5oY439Ju+2X7JPYFFxHg71ivMSKlfWuR0CqudDa87FM7bdBndlIQYg
	 fBv0FHyfVN0CXj8npj5oxjOyaFmoGTehXvQFSFOu5i+92SYlgsRSGf3ytniOlKeqn0Gd6
	 9MEcbY8CUhpgrOio2TYhkHOsvEoTY4GC6+4s5CPGx6iGOCXuhSggPhRBtTFge8ZPBiqvL
	 F3SA9HG9AlupFx6lyv8QqoSjeRtWIIeJjgaVFmgmPgGnDwMlTWQrZPFZGxijdN784zubd
	 KQk+BoxUOryAZ/dzAdQwiAuWbQpwAj4biCRfLTI1Tai4frS8IJALw3I3iRh3PB4xppA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424274;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HAVusIRHulo+jziSPxksTCKhgPBk7yzEarVNSsSKXwY=;
	b=p6i/3liFK7Z/SvYRrzTyK7bqTPUh8UdoRcLF3HCG8cnoZ9NBe5TMpVEo2F9/7eKfwJ9X
	 Av863Gz7DZE2NhmFpow3lPY7v+6Hp4o30TC5aKanKJydKFxvqlQIATYFmC15xtUyvZgit
	 hqhwvoU2BkIcMGkdusGfF2ixSBgBGYwq7Nj2boqCtGxHZOKmdYFs8cOUwr2bnBjGu3Nj6
	 t11XGYDPZvN3fHXeDJGzhKE29As4E92pFx8K3awwM+3ZO+2njWYwaRJNJA+a3WibK/lxp
	 bYWBt524HA9qK/tbeOom9HWUVNkARcJAa5N5Qv0WbGHli3BI60G1nPfHUvqf8OmCK2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424274;
	bh=HAVusIRHulo+jziSPxksTCKhgPBk7yzEarVNSsSKXwY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qaYMJEvXWfnS8lRtswI1kouY7p+qmNc563tv3wCLXoJdYBuzmr1iPsETJGHyauuDS
	 tA9YM6xk3f4/eHTX5wKd5XRW/pjvX40++5nQOmDgvEQp9joJFPcxtMgeHllrtFY0W+
	 pvIID7h+4D+zXmagKVfZJgEbSP2Alr1roJtpsjsimp5KDLmV2eo8oDLbOJyRxJLIep
	 S7ohgPbPaQzInkPxG1R4SR2dDe86ZciitZdkT+pqJpzIkSdQ2kEiRdPepP0+fZpMN9
	 83Q9T8OfjLQW7wmKZOzoMihrpwcuqxbHAW9Kk8a5iG/SIMf9rEAt9TsqKlxdVIfqrQ
	 yx9bNu6wzufnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 245E560E8A;
	Wed, 16 Dec 2026 12:31:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C3FE6372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A91DB40F06
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UA8veXF5HI-1 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:31:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B885640F08
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=WLXqZ75z
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B885640F08
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:02 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so18564775e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424261; x=1798029061;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HAVusIRHulo+jziSPxksTCKhgPBk7yzEarVNSsSKXwY=;
 b=WLXqZ75z1uS4WRiaPt03SN7DPWdywSEq3iUlpxSxsUiIhRnCcuMhggMUaCl99VuonI
 B/+6zSAAU2tOj0j5vDcsX0jEwuRFC2kT7T2HPQq7H55/1/fdowc3MKxPHCbjYx3ofhGX
 bJ8cizchmxAZjF+mzYRDh10EQbhWRHoVKIUKJ72YpJBex+7bRdbewjHCuz4TseeKZNf8
 xFoTIC6nKIHukewiJXrfC19/bCORqct8H7ru05EJkQ8S+nBpgrpy5nLrJWTapTUaQShq
 BqeBfz/sQMujRaCvku00WLChCWU3IHHIn+35eKW1ka7WsgCVRWaFZF9Q13Oq72HDVUmC
 ZrIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424261; x=1798029061;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HAVusIRHulo+jziSPxksTCKhgPBk7yzEarVNSsSKXwY=;
 b=f/DVRhOoO8s8lJnMMH7kEtt32CR38STPS5yVBZirVwrI3PQyJ3YsxRDKVN4VVyjjbv
 /DavyKC3EcjKBFeJ3X5JGZAL3lPR649VMZQR2OOaGW10jPHv8gaKRRXkDB/zOZRd6PaR
 d07Q0BTi3VtGSbMf/bacD+3+LWMWiacKI8q+E8Wctj4X0GO2j0RDx6RBiNjI1nckdUnR
 Fh5LDkopTFKjqz7B7zOXyDwRX8S1aKhpOyos7PSdHCHdBrmc4QmMmJ+l+BQFaUx+jUce
 a6afDh/LxUHM4bQQiLxd6dM9diqFyLQbyasgz4ov9BbISLGnaI/+3cgxo0/KHaH4J3TU
 dKpw==
X-Gm-Message-State: AB4q+uHQCoY2bBZh9ppwFMY0Vg3gUfYWFHKiar85cUwXsGHQdkiXLC3l
 8KZTngT7qhGZKS6n8OCYL+R89C/Wf2xC/SQxr2r/rAC9U4qvJU8+hjV+O4jld5g4gKs=
X-Gm-Gg: AZFdTZe9W9xAFqxxT0UXNYOc6ZaxQPGp51FivVnOzfMEEWR7EWLKIlwUE0D3uuGzKs4
 Z3ir90B2ThZz4hkHsBjrQaeqVUzzD2rj4jk557wpZNqImVNTqEKmY0RmBA02kO0ow8sePndgrZz
 6BvSAvKagGTaRpdEYyPBOVZNMkvw2CjPClFrcMFL/DRoHT9unTJs1YPq3MC7xb85X43fW+vsyjZ
 UJINhyUVxFeP/37LelIkmq/7dCxiIdksSH0Pmoq/CxTNWRPCvpgYLbeteotEliEgWXny0ukJ8aG
 emQ5hn+AcjKMnL3/fzIcmoH33iodpuLY8WH0+t7olUx7/4DMbgNm6dHzmnc21mtnwPavdVSUxX2
 6pproQiJG+DMaXZF+dX1uFe+JD58XUV0q5CZcpC3JfgKiG3+3GkEPV7FqnmI8kqBhfcLK7y36iC
 ZS5/nZJDVAGFDQbpY2KT0q7W6s/032hzA3W6f06NW/XbVlXeWk57o60Y6aRTrQXO4AFD4MQjG+k
 p89PVV2EMr+jhIrBqtkH8DMXNYfjo6/woGdtzgCmbADec2kQFIpLYR2B9oB3ubP0VSgNAjhr/se
 EEAplSd6YD0Ri5cyOZs7yOrWpwAUKclacJ9WBA8XDwgCzjaVem+GxVd/w2mpy//W6uv6lwkBTCV
 Yrg==
X-Received: by 2002:a05:600c:6610:b0:4a7:7f3f:6f8e with SMTP id
 5b1f17b1804b1-4bd92bf739dmr46637745e9.0.1797424261083; 
 Wed, 16 Dec 2026 04:31:01 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8968fc11sm135974025e9.0.2026.12.16.04.31.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:31:00 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:45 +0100
Subject: [PATCH v3 08/11] env: flash: Only mark a valid copy active in
 env_flash_load()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-8-50fb07d4d3f4@baylibre.com>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
In-Reply-To: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After an env erase, or on a blank flash, both copies are blank, but
env_flash_load() still writes the active flag into the current one and
warns that it recovered the environment.
Check its CRC first, as it is done for the obsolete flag.

Boot after an env erase, before this patch:

  Loading Environment from Flash.... done
  Un-Protected 1 sectors
  . done
  Protected 1 sectors
  *** Warning - some problems detected reading environment; recovered successfully

  *** Warning - bad CRC, using default environment

After:

  Loading Environment from Flash...*** Warning - bad CRC, using default environment

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/env/flash.c b/env/flash.c
index cd5474acddf5..db6af4b9d76e 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -325,7 +325,8 @@ static int env_flash_load(void)
 	}
 
 	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
-	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
+	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE &&
+	    crc32(0, flash_addr->data, ENV_SIZE) == flash_addr->crc) {
 		gd->env_valid = ENV_REDUND;
 		env_flash_set_flag(flash_addr, ENV_REDUND_ACTIVE);
 	}

-- 
2.56.1

