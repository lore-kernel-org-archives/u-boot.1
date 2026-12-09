Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3E3606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DjUMbAXS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=m.gmane-mx.org header.i=@m.gmane-mx.org header.a=rsa-sha256 header.s=ciao2026 header.b=hHFQ+G4X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F23A060AB3;
	Wed,  9 Dec 2026 17:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kJOa-VQhu527; Wed,  9 Dec 2026 17:58:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 574B0608C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796839098;
	b=bM3drQoGADIWIQUpGbKPv5OcHewx2jiGog+V+BQjGU3mg7cNdE9ELShpqgkCO26VUPTN
	 8dTg28gAM4QZ5BkFuOpsY6Ah3cXoXzsZOnV/GA0tTtTWTZbNfdeZVcmK2o0j2cLEX/flk
	 pp63tefIK0oVVrD+ODqCmmBuSNhGf4tYdZnYQ0qhSG/7Imun3eNxpZau1wtBhNuk3skKX
	 6hrPW94nae9rYImx2eZORBFpgkD3jkhzkTxJ4BfYsidxeP5dG5zq2XK1c4c7KCDYcW8nr
	 0/sweNowdXw5jAypQxrtU8u98zDwQAZoczAGVXSjPGFy8Jy+3m4D48oX0bnFjYuS0oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796839098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:X-Injected-Via-Gmane:To:From:Subject:
	 Date:Message-ID:References:MIME-Version:Content-Type:User-Agent:
	 Cancel-Lock:In-Reply-To:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZUXRuXHAvlA06XxGHuonCPTvwraPF2h5XGWw/IJyWb0=;
	b=Idqxpq16Mf7l4nwNKcbsMr5ZD+QKzTXnoikLAoT4H6zw16bjyT66VnpHaewNCjdCyH31
	 sp0w+jRzVW+CnNx/Nci5p4ddfjwrXzGFtVNdG6i1T8Od64jaSy6pX1F6ivDfGldZG15f2
	 HSY0V6pnM8L8KZa0seuYao7dHdRtWuQvVA197cV8XlnMoKoM9i8KGlL/nn+0Dh20XVX3I
	 RMdOdC/TIKUm13LAsCzZTKjD8axUcTAqQaOON/BhvmdY7vJUu7VUi/8Ear1NXl7QbBQ0A
	 bICc0ddIQcKI0ekyv758ijv2BiIGuIcfxjo7DA3oRIXuVFjSx+LxezBcypsWKrYBoGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=iro.umontreal.ca;
	spf=fail smtp.mailfrom=m.gmane-mx.org;
	dkim=pass header.d=m.gmane-mx.org header.i=@m.gmane-mx.org header.a=rsa-sha256 header.s=ciao2026 header.b=hHFQ+G4X;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796839098;
	bh=ZUXRuXHAvlA06XxGHuonCPTvwraPF2h5XGWw/IJyWb0=;
	h=To:From:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DjUMbAXSke5RAkIdjLwcUmHgXqIWJCLkRrEjkPK6pVKF8GNcqlqXsXbnRlY8uHkPD
	 x40QlyOtkSqDOj06Ifv2YZiJB/2kpYxbflFCQ1AAiJuMBH8IzEA0oIL/M7rn18l0S+
	 YSwnZvedj+YWnJNKsH5rEEK2kYoEPoC9P5zKl0SECwEkvVowWs/N2GhsEEh3EC/xvc
	 Gi30StSqx1Miu5jI8FZjl+yze3ZqUjito6GbLCuZHuug3vdAUIWqck0OGxN9THpI3Q
	 Iwu/bFGgkclA1qbErh5VQDClj181/+E8m7YzfTTdSa+67nFngIawBDo6ut0la3/1WG
	 RBxBF/uiJ/Row==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 574B0608C7;
	Wed,  9 Dec 2026 17:58:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6278C372
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:52:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 48548606CF;
 Wed,  9 Dec 2026 16:52:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PtETBtHsB4pF; Wed,  9 Dec 2026 16:52:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BA87F60685
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=gcbu-u-boot-users@m.gmane-mx.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=fail (p=quarantine dis=none)
 header.from=iro.umontreal.ca
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=m.gmane-mx.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=m.gmane-mx.org header.i=@m.gmane-mx.org
 header.a=rsa-sha256 header.s=ciao2026 header.b=hHFQ+G4X
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BA87F60685
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:52:25 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 4282E847DE; Wed,  9 Dec 2026 17:52:23 +0100 (CET)
Received: from ciao.gmane.io (ciao.gmane.io [49.12.148.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id E432283108
 for <u-boot@lists.denx.de>; Wed,  9 Dec 2026 17:52:15 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=iro.umontreal.ca
Authentication-Results: phobos.denx.de; spf=pass
 smtp.mailfrom=gcbu-u-boot-users@m.gmane-mx.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=m.gmane-mx.org; s=ciao2026; h=In-Reply-To:Content-Type:MIME-Version:
 References:Message-ID:Date:Subject:From:To:Sender:Reply-To:Cc:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZUXRuXHAvlA06XxGHuonCPTvwraPF2h5XGWw/IJyWb0=; b=hHFQ+G4X2fUsbbuX2/Tz5lm3p4
 xnkk79NdQh0OSn2NpW/+bvRAPkyczbhQTcTnhbdeG3Wn8sRNhXuzObFv0b/ayOiJ6WJ0+T8CutsnD
 LJvBLQy5q2WeEbAKH3VpJRDSfi2GK5FvDe/AG7zWTMJgvYA82j0Kbx0mFzDczRlaiuusjsGTET4op
 I6lTBKGRwGAd6yLxik8vhcWA22IzSult3L4Jyj35QF1vvZ9ukYCi/pCmh1CCYDgBSFRem5d56BFwQ
 wqJSZCHCxxJjJXXK7QaIqpYGzWX0tTkKFVeWT4KyduCzgAfT7n6tTjn5Lamf2iPjBoOPamRFoXPoU
 kS+3pbzg==;
Received: from list by ciao.gmane.io with local (Exim 4.98.2)
 (envelope-from <gcbu-u-boot-users@m.gmane-mx.org>)
 id 1xbKtk-000000087bx-01GA for u-boot@lists.denx.de;
 Wed, 09 Dec 2026 17:52:08 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: u-boot@lists.denx.de
From: Stefan Monnier <monnier@iro.umontreal.ca>
Subject: Re: [PATCH 1/5] linux: import cleanup helpers from Linux v7.4-rc6
Date: Wed, 09 Dec 2026 11:51:58 -0500
Message-ID: <jwvpkva2ye5.fsf-monnier+gmane.comp.boot-loaders.u-boot@gnu.org>
References: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
 <20261208-cleanup-api-v1-1-564d6afd34d8__22919.5463865594$1796782693$gmane$org@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
User-Agent: Gnus/5.13 (Gnus v5.13)
Cancel-Lock: sha1:/N3Vb7T6pUgq5MlxatNjgKMq2yA=
In-Reply-To: <20261208-cleanup-api-v1-1-564d6afd34d8__22919.5463865594$1796782693$gmane$org@nxp.com>
 (message from Peng Fan <peng.fan@linux.dev> on Tue,
 08 Dec 2026 23:01:50 +0800)
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Wed, 09 Dec 2026 17:58:16 +0000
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
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +/**
> + * DOC: scope-based cleanup helpers
> + *
> + * The "goto error" pattern is notorious for introducing subtle resource
> + * leaks. It is tedious and error prone to add new resource acquisition
> + * constraints into code paths that already have several unwind
> + * conditions. The "cleanup" helpers enable the compiler to help with
> + * this tedium and can aid in maintaining LIFO (last in first out)
> + * unwind ordering to avoid unintentional leaks.
[...]

Should this state somewhere that it uses the `__cleanup` attribute GNU
C extension?


=== Stefan

