Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F9B606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 00:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GTvXFz9i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nspSD+FF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96AC760651;
	Sat, 26 Dec 2026 00:31:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I17rLulRDQ7C; Sat, 26 Dec 2026 00:31:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A2EF660644
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798245109;
	b=mxQtugxE/HVPzjOAAZzKyJzSwaPyya4M5+Eigspk/kOurIWjZHMO/2tvlRzoVWv/Igyd
	 pG5c6Vn3DvWmZPNrNof5QuyTA17+NV49K1snUHYpHOoeHzYpwWHwM0XR8ExHYIlbEJhG5
	 3ohE86CcjuHryGkcGGjIalZkCjxuGdgU7DaUQJFw8KjylO1J4dS9KGMjKhSb8znOebmTP
	 xrellsrjvgXT6s+YgU1+iQZOreC7iWpOo64DgmCopG40L5Ih9gn8WFJCW5dkUCVhLJJcV
	 C7JxAK4/9l8yGU2LPYXyTGHThJZXZnnJAGJEeTTWVbFluLlt71HjvPBP9E0OzxYEM/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798245109;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=8ZT8eCuwyZOFdItWaiDavRbzfiLqL6L2XrDgqWx6T4o=;
	b=BDel7eEcOf5lYF8Ltt3Tm4REJvmjYuhrSGUtFcEQ4pdF5zyw774DgqZH6H3ukliixH4T
	 Y//gx2Ds7P3ucmFV4wA8QzwX+V5cFlrqwDHymExi43uUx5UcOxixkOS+JP5p2jsTlfeQR
	 uC5UkIIcjHo8oKujBiQR7ZHyIamc+WUWCXmjhJBUNMg6kg2ZNNpHpxqnIlPD63SAX4jrF
	 jw8I9BlAcYRJrumN+wmYrRVhTMgIhrmbc93WhVJtNFqKEZCOPJtUpZ1dvt3O31kiCU/aG
	 tyHpZm8Ix2CRNKfsQZBTdw32Q/+4TxzhojoWxlYh3QWIf0ypIctogC/O+Xr0Eg/Wniw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nspSD+FF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798245109;
	bh=8ZT8eCuwyZOFdItWaiDavRbzfiLqL6L2XrDgqWx6T4o=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GTvXFz9iyOf4hVqp4RyojlIrC5bkmbenWtOMNfjplN5n/al4huHdq3C8+/Hva31Ag
	 7j2SD0lzQPCgIjgBPtOrOxzp2ylFnl957SGuV0GNhZnpgwhhnq6CQqHBArC1vScHcj
	 vUVCKWih0UJnqIGRpEXuCAzYx5dP71UKKnd5WjJQ60NvEwDTKEAc//kMH3Fhf5A6om
	 AhwpTy8EJiOsju/62EgCY8mP0pv/vtkepl+RJCvRzg0rAAWX0EbmNGAdTkSuzk4Fd/
	 lzcO4ZIUbesOanEkUUVgdnkkQSEJsFUNVSN42QpjhmB+QtpIy/1UFSYQlkxDKdRf3G
	 ++iEGs7C2W0Ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A2EF660644;
	Sat, 26 Dec 2026 00:31:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B051743
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A22AF60644
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ChBnYvyZ1G2i for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 00:31:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A60A76062C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=nspSD+FF
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A60A76062C
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:47 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-71dff013abaso1204728eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798245106; x=1798849906;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8ZT8eCuwyZOFdItWaiDavRbzfiLqL6L2XrDgqWx6T4o=;
 b=nspSD+FFziVkz+HVyseFvXm0Rq+cDjvXiB432RaAHchDiNi/ATHcRTFcjDuTeko5md
 z/LhhGhwquiWhl4Ay/erDyUzBBjUSmCyOyXUWrQb2mUPLgRL5zyPOvDFcDE7csIFyicN
 JhHYVWpob3LBwMkh114hKovzT/njVvcPpvpb8rhkgLGsmUHwiFkIGnXSvBu8TU37sjRf
 6XWe3Ofxm0qNFteqjLkE3+0Bg1S6Nnmu+ZhHHMh8fskJLO14ZgNw2SQQQiC5FinNI19F
 Miu25dfXja2jxK8X+d6OQkJYhVtQDnCHXTaY04wKRg0Uu/JcpZg2wn2rJ+lqwmCjBWUP
 6Qdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798245106; x=1798849906;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8ZT8eCuwyZOFdItWaiDavRbzfiLqL6L2XrDgqWx6T4o=;
 b=kpy94Wam5BmwRUvCPvh48+hTXiZwLnzNgJGPsHoIJuX2i+W5e0YfxTwRXEJcu22mgl
 +204u914h8yNLRHsHg7UB2QDTcfqjxHM41LqJrythnnPIxZIkDdnaVhk9/B2uwRaZ3LK
 Y1/FwKbK+JiJWV2Dm4ZjiHS+LpiXDjKPehVBoxJghiKdfKIwohU6v0+TcRz9E3eDNWsr
 hnFRpQj5mebQtqCJhbvjdd4ljYG0Buw7IVn0TmigrROUgpVGBp58347d4LnDEUJR6h45
 svqWe8y5V16WDcS2Jbz2OvHqcKMmsGnOjGHeEFj46FTvXrcfOhq2105ltYonR2NJ4RGE
 Pc6g==
X-Gm-Message-State: AB4q+uHxoDG7x7xyCxzD7L98xulrK8RBJg8SGYKX3RYNRZ2SbBdgYrVJ
 0Tk79rvew/mSHtuXQAnwQVx9npiNq4gRrRro4EdFtyG/UybQtEaaKvbF
X-Gm-Gg: AZFdTZe+bZVyW32wtzOOtjiBqYpriE9Rj4ys0g+9EeiEqVLhP4kZUjVDbtE8y8+UFuq
 cM0ZLzPJGs+Y90UE1rgB7yg0tm4XUae1TtQ7OpwqG+Ew55NEkP/9KrjMkLJwo5IVnWglAw+6xj1
 2Ii+KweCWqpROhiXwzWuMsxWsV6mLm7Jdg+TUGDUkVIzTbQVD1ZySiNB28/5hHF9emhFHjPO5Fu
 1MXwJhOz1uN5yT+HoTolZvTzKQfBVti0K/KxQ5tysYZyCOJtW4SvcY0bkcOUksrWdzvU9NeAlbM
 IRTwwyezcn71aClZXhBnGI/zqJMZuC9OU6mTksGXGIw5tHZLTlLGs7KON6LXSAkNY0IWbbGKB/2
 Keh44UPUZJKX4WmjMFeLTjXmweOCdgY0Y+VxJ7dsboERsiOnR7Zf6ikPe2I8q3POAdYmn42GJwY
 xqAyEmP6ZvIVV8K8kR6b9upB2IWmcvLfUmeUKLy1s+gj9GE7MryRxBnOgoZBUGyicvoxQKC0KOy
 eRTr9UDdDcnpL0MF1MGeJQ2qHQ8mNlrA0Kp3oIVJQd2bbCG7yzluZODXzekAbq7QFTB+c+MyzC3
 LQVYZCGDuNQMoFUsDOBxPGF58qcVYU/IbAXLy0iM0M0Z29b8YfTA2XkOr+QYM6XMisG01Ke8X91
 zurjCL5PUdGY/HtRHjZSHoeG/1JIca+MSzdHjOkMQh3zRB5R2ZJffTVBrpp9djFX9SFTQfTzfeP
 0cDtszdHbUfcmttnyVCrTYoOjXbpfnp82IV9YhC9lY6cjVPQwDPZhDECtGYn8rZ1/SvLEaCmFNA
 +B1
X-Received: by 2002:a05:6820:f13a:b0:71a:cee1:caa6 with SMTP id
 006d021491bc7-73ac7113ebdmr8203017eaf.59.1798245106235; 
 Fri, 25 Dec 2026 16:31:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60e175bbsm15711805eaf.2.2026.12.25.16.31.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 16:31:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/5] net: lwip: report network boot progress and timing
Date: Fri, 25 Dec 2026 17:31:35 -0700
Message-Id: <20261225-submit-lwip-boot-progress-v1-v1-0-3dc5360e24a4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywrCQAyF4VcpWRtwQq3gq4iLThtrRDtDMr1A6
 bsbdXPgW5x/A2MVNrhUGyjPYpJGRzhU0D3acWCU3g10pCYQ1WhTfEvB1yIZY0oFs6ZB2QzngNT
 yierGh8/giax8l/WXv97+9v+Tu/Jtwr5/AGDkYAWAAAAA
X-Change-ID: 20261224-submit-lwip-boot-progress-v1-2ae5246e52e7
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Igor Velkov <iav@iav.lv>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 James Hilliard <james.hilliard1@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boards such as the Zyxel NSA325 use boot progress notifications to
show when a network download starts, when an image is ready and when
the transfer fails. These notifications are missing from the lwIP
commands, so switching network stacks also changes the boot LEDs.

Share the image and autostart notifications with the legacy stack.
Let each lwIP command report its own result once, even if it retries
or calls another protocol to fetch the file. A successful address-only
request still reports that no image was loaded.

Use the existing Ethernet, BOOTP and TFTP markers in bootstage reports
and check the board callbacks in the sandbox DHCP handoff test.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
James Hilliard (5):
      net: share bootstage reporting around network autostart
      net: lwip: report network boot command progress
      cmd: lwip: report network boot progress for wget downloads
      net: lwip: record Ethernet, BOOTP and TFTP bootstage timings
      test: dm: check lwIP boot progress across DHCP handoffs

 cmd/lwip/wget.c                  | 74 +++++++++++++++++++++++---------------
 cmd/net-common.c                 | 21 +++++++++++
 cmd/net.c                        | 16 +--------
 configs/sandbox64_lwip_defconfig |  1 +
 include/net-common.h             | 10 ++++++
 include/net-lwip.h               | 28 +++++++++++++++
 net/lwip/dhcp.c                  | 77 ++++++++++++++++++++++++++--------------
 net/lwip/dhcp6.c                 | 15 ++++----
 net/lwip/net-lwip.c              | 37 +++++++++++++++++++
 net/lwip/nfs.c                   | 34 ++++++++++++------
 net/lwip/rarp.c                  | 24 ++++++++-----
 net/lwip/tftp.c                  | 47 ++++++++++++++----------
 test/dm/lwip_dhcp.c              | 41 +++++++++++++++++++++
 13 files changed, 311 insertions(+), 114 deletions(-)
---
base-commit: 9942f5e471bb7f66ab85ebc0e6c39534f6902d47
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
change-id: 20261224-submit-lwip-boot-progress-v1-2ae5246e52e7

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

