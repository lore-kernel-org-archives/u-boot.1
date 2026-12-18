Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEA7606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gPNdZXt8;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=m96XG232
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DF058215C;
	Fri, 18 Dec 2026 13:27:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jJ0GwAXUOvTn; Fri, 18 Dec 2026 13:27:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4FFD18212D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600445;
	b=NO4eG67LYT7wvpqng3LCACvccHHWN6Wi2gMQ6lUXI7OdIiRefgQ6BVtLkGeHIxNZXdQ+
	 zBlDGqS8bO+TbkFEAgx3/75qjgkFD44/C0Ksne3x5KfTVHPOLE2M2y/jFB39DKae8Axd7
	 QTaGN7ZxHcXwr/qYM5azbBNvEIqcP0pZRjqv3pQxru/zVFgx0+MSmNp12Ayg0aHZJDCQM
	 bMhD49H8nI02QDMX/UIx9TXCJdz+NAF2PVnNH/xoYkSlw73NIoLhyoud/V7CyWhWo3GtN
	 netPX0tg+eq+0wOoIMdNwHpPzou5jHdJNjPfyKiH1mOwCirKfj7sADBXluC//NWZxUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+89zNaLET/d90bOPm9Xfa7teNRoOmsEhAc1PwsDMCZg=;
	b=hQD+eKuqnb+5ieQ/Cw0VZXApUSuOa4qpPT+xQNOtes+Q77N5ggyuWOletknOg3eubEkp
	 rG3hCW732q8FexT3waAE14BEWWv834aouBk6ktX8HdvN8iEJj+rW0RbPkJ9fjj0bpy+eq
	 UUQ26xQ5x1xF1UJSVbrcAFATzVBrmGOMOZjDd3GAztt+IowH3cVBoCPgXMvKGy9UlvnCE
	 UcFRRT7P7VfIWWH9vjHfqvKziCZd7cbYtsEz5o/AYcyBXPInlae4H2rRnCtAUTndy+2I3
	 NVQFyopXwTQ7JLShU7VzqHx89tJiiU4b9SancgMs965B+Q5UeRmeH8yE1bm78BTytTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797600445;
	bh=+89zNaLET/d90bOPm9Xfa7teNRoOmsEhAc1PwsDMCZg=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gPNdZXt8ni7gHPqrF4lhG9SvG2Kq7M7rGNYSX9jByP2ZGNEAk1EC11Wc0D8jZvwNe
	 vRhlJlwysvGo97hVmZyrgsBe9ONWGHK8VQfq+fAsdTPHtJ/ZBdGsAacRZMjSLCgpj4
	 ZJ3TQrRPyy7OqaZu9eezoquEeJUAcbxf0AE9CUNXiVMlnD2n30aiCIVwshXFaYlkXs
	 iDGvuSR4QLtEqZp60TP3R2cgqE0iqTU+vyD5k4FuCkf32eCpjZxvrsKV9XjgvHwCuR
	 EELz9zI1iqNpAOdL2731rQTjHAKqGhM+GFali0214I/EoZEMz0G/lToxv72ebFH8SY
	 bCbi6aO80/eog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FFD18212D;
	Fri, 18 Dec 2026 13:27:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A50CF1BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 967CC60FAD
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XNJ6Eo9vu42e for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 07:40:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8BC5660FA5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=m96XG232
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8BC5660FA5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:40:13 +0000 (UTC)
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 9BC643F28B
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797579611;
 bh=+89zNaLET/d90bOPm9Xfa7teNRoOmsEhAc1PwsDMCZg=;
 h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=m96XG232CiSLQhmF6HgfAOqN98364fikkkaE/UXpRHo+UZV4dMhWaBFHS1f3SV97S
 Rb+vSBs0oFWYg9iuwmlBlO1o6hobDhmY4lxvsHb+5XRVd1BB0GQi/pAFOR3jyPPwYL
 NIusnUKXjCwFRhKakZ8bpuqrP06M285j7JeLVt+sHd7ClW9gGXmkDkC84IFZc9Q7ou
 W6ygFI28vzmG16s4EPbu1FTWVmyO6u592rSF7LkbzDSctzvughdWeld36sBXeoq48L
 gqQJprUthTbjMJqloeY0KYX6b9FOdnM4Wfk245ZksZ2dZ0Mmq0pyA34cElFKRhsWwv
 yRxVRsmyuWFQe2fzpC17O0NSmPK/jAQ3cXEy6NAOgijX0Up7jQrH1OJq0tEL7FhPjG
 pxXvl45t5joNFNJLv/3itpWnhxBmW5DH2BxR4jVv9u5+trzUTXleK4p0vHHAvFgTdB
 qV4HrtMB24GjwllyDMpOQzlO7t68OdPbOg7TX4P9wEQzeKjRIFxzFp6xm6g13E1mVm
 VN2ULm3DPq9GoMYPHp+ITeN+BsrnyZ/2s3fj2b5NQWVOIPKgOH4DiNbHTNkfyfQ0qt
 AWVwlPwnqvVxNE7OQ45abVzRe8eyMlsudb/sBiiHr3i2mltSWUbnVWPYCOHfKneiTa
 dNWPNhcomN5EWIWx3XfzPTPk=
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b93133b79cso1315718a91.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 23:40:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797579610; x=1798184410;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+89zNaLET/d90bOPm9Xfa7teNRoOmsEhAc1PwsDMCZg=;
 b=fMWVC/0ugTjROVrk/ViWeHN1vFyQyCDPhs8HzXHBgP1yMic8VIr0Yo5FhsDFRFq5xK
 0aJ/oQTv+udMcsxbCVRKYcM+5BQnb1jJTkUTPaRuQ58B7sFskO3rI/nQfVy9fdPU9Fw6
 ZX201eU5jlalQcnQTyDmw962IRV+TZHt9GpIW8Wll2LpeC1HMRAB7yGD7C637YfWGhLk
 K7Z3bIzv0YplWiAz7kjSXQRkS5rvTEFJ+Pj70p0ssK2thJFrh5OTLXgycslGkPcVZE28
 YMZdCHXsn/u3oWYf10JClWALE5BmJYjtFGmKumyIrshZXDF25XSotHLSma9FzWn3EAjh
 B9ig==
X-Gm-Message-State: AB4q+uFwPc/T5ljeOQxPlMZQay5RuAtDmYw9ISk+0xhU+xPwgHj8llVV
 1PazS0Uje2rzkCrttfc+CltE+oUMIBaLEaOLi22/hrRmiTKO6oHLJ5T5ATn8yu5ECoPc27xzYXZ
 oAUIqkr475uTSjEow/gtdgnT6lVOYR6BcWmx0GGTGhA04UUggadlATpLSrJj73UE2vnxveY0vB1
 L4IGunSOj6deTUrbbxfA==
X-Gm-Gg: AZFdTZcMWVVS9ekWDXT+lUViyWwpM0a7UknL+B1+YjycHoyqNXZn7FEY9OBvFADVTX+
 tq+6Cdh90E2AWEllY9qtVzpDovu4FI0EgE+uU3iIe46j2HC0DMn1wHKg/GdAO1lhYNykFUO+IsZ
 E1jgfwuE2hdr0hosu971VYsEhzrjV9Vc+YHaHGCs7XQjJy2DTQa+F3uksvXFgaB0D9mLkYLbOZo
 GGZr9EfMy3B/xS6eldGwTlRuOssD+bmJJWB0odpaGQX3WTRtF7fhQYrZou1dfNaQa/A6TKdClp3
 4Cn7Crk6zMtniKPwcMnWRwxl4iNi6PNwFX8SEIlQzygK+zBaSwOFx4U8mocJea5Dat1PSzgegkJ
 xvPBiuJY0NOlsK5x+mGiiX3BSMw855CCBkDLBQkKHcho1QrvJJJ+FWhJo2iTyq2WV535iwMWVZr
 YWp1g5szTw9LKK3fMVKy/BKHiTUt9aKYkfQZLq8TmEQqEpjY+xEfIJrSJSsWCMiyWd0d9un7AW
X-Received: by 2002:a17:90a:e18e:b0:3b3:cab4:5060 with SMTP id
 98e67ed59e1d1-3b96fe5b940mr3597910a91.17.1797579609720; 
 Thu, 17 Dec 2026 23:40:09 -0800 (PST)
X-Received: by 2002:a17:90a:e18e:b0:3b3:cab4:5060 with SMTP id
 98e67ed59e1d1-3b96fe5b940mr3597878a91.17.1797579609207; 
 Thu, 17 Dec 2026 23:40:09 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-bd64-43f6-694b-1c71-8a2c.dynamic-ip6.hinet.net.
 [2001:b011:3808:bd64:43f6:694b:1c71:8a2c])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f55d6913ffsm21528275ad.68.2026.12.17.23.40.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:40:08 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v1 0/4] cmd: pstore: handle the dump records as Linux does
Date: Fri, 18 Dec 2026 07:28:06 +0000
Message-ID: <20261218072806.869652-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217223612.GI3263933@bill-the-cat>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261217221928.GA1236623@bill-the-cat>
 <20261217223612.GI3263933@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:27:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Thu, Dec 17, 2026 at 04:36:12PM -0600, Tom Rini wrote:
> On Thu, Dec 17, 2026 at 04:19:28PM -0600, Tom Rini wrote:

[...]

> > This reliably fails on arm64 sandbox:
> > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181856
> > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181855
> > https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181788
>
> OK, the disk full ones I should have spotted first, but,
> ci-aarch64-runner2 is one of the OSU OSL runners and doesn't have the
> general disk space problem from being shared with other projects.
> Re-running again and
> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181933 is another
> failure.

Thanks for running it. The fault is in the test of patch 4.
test_pstore_compressed_dump runs "pstore display dump" on records that
hold about 24 KiB of text once they are decompressed, and sandbox also
draws what it prints on its video console. On my x86 machine a sandbox
run that loads these records and displays them takes 8.7 s, and 0.15 s
with stdout and stderr set to serial only.

The test log of job 181933 shows the command still printing the fourth
record when the 30 s timeout of the test console ends it, with about a
fifth of the text left.

I can reproduce the timeout with a CPU limit, which is enough for now,
so I do not need the contributor setup. Thank you for the offer. My
arm64 runner is an Apple M4 machine, where this test passes in 15 s.
With the container of the CI image limited to half a CPU there (docker
update --cpus=0.5), the pstore tests that are already in the tree take
about as long as in job 181933, the last one longer, and this test
fails in the same way:

                                     job 181933   M4, half a CPU
  test_pstore_display_all_records       13.29 s          13.42 s
  test_pstore_display_one_record         5.16 s           4.96 s
  test_pstore_cut_dump_header            4.49 s           4.52 s
  test_pstore_zone_layout               14.94 s          19.11 s
  test_pstore_compressed_dump           timeout          timeout

The same limit gives the same timeout on my x86 machine.

I will fix the test in v2.

Thanks,
Aristo
