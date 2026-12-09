Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39676606A338
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 15:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kJ1OsXrT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=phSNxNdI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12C9740519;
	Wed,  9 Dec 2026 15:26:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 15NZ8ErPlsYE; Wed,  9 Dec 2026 15:26:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3CBBA40448
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796829971;
	b=WZSHjzf5Tlob6EYw5Yhfur6282n/+1QCfrDX7mJzR8W+D4R27pUqEj+C63Xf/d8X2afn
	 WhjsF5GGGoTBx12/bPuzJKfzWUWoTmSqO3nhfIYKw3U1xLQnx4sHAhwDi+Ti9i+VcjdiH
	 fp4rcMrmqHLPZo8Ugx+Z3sg3yG8ILAdoUEA7XcxXAWjoSxHTYEvSmQneedSyeclIMG7xZ
	 I0rXEX+3R4K+XHknqfMqGnsVBB2Jct0zMyzaxZ6UlkowRxi3CdmRGzwRq4100AqSmRj9o
	 eMHetYOFYJCHC1cHIOLqEZJ1r4pId1MHlm0em3pfmPb5hGhc5WFTI+YHxMoXkmMUQZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796829971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=KSaln3Ypcsc0HafoktxSPMdhrA22cjJZDULy9a4twTc=;
	b=XAcZN9sqgxqIW7CCSHaaQIcXoITxVYjR53YrM1gJ9HVKdAnCM2URmMUaeNO2b0wHMp9a
	 HJ7XSeorATatLzcwuFc5YcPBX8gSdtj9Baw8+9swnT2H5wKtlRU9XqN/HenZVvyJrPQs7
	 U4oKfzjQgv2iQm+KzUUK8VKhPC2sQAG7QpcDCm8wh4tn9GuZgb9o5D1nTmty/CWor6ZD9
	 aJXVzvj1B6500/4ccr/vAqqqgLSKgjhqCRC8KCho90r5zmXosJzIENn80jq8FC+1g3RYc
	 3WQAkrGaCQNfJed1dX0L+/0f2/Aw9akpvyH5/1sd26+TYUZAGclCHa3yXmH0Y7GZLyg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=phSNxNdI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796829971;
	bh=KSaln3Ypcsc0HafoktxSPMdhrA22cjJZDULy9a4twTc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kJ1OsXrTaY8sRZTCQ0NzOSrxW8NxKhDF6hwL5Vge6p0SJjPu334S/etzOHpeAnAjf
	 BewR6V8G69s56ZX6DFy3NY33iY0wAmYEFmYsewUADzocPs2bvPZXrMgK8lvDhDEDU3
	 lvjNcYcyMvbueR92ODMTJM9FgwxmisQQKMRn0XoQVnneOt8iveQIvNIixuA2kTBpRK
	 pI+4qUIkXIC2NKNNeft6thvP/99G1+QSl9+iykuA7/nMRoJRbaLw28Zkhray1cPgrU
	 draxu3Ybmzte32hOgxVPOAMRvJLeuNktlgD7mMLDwWOS4/jDHAnosMeJS10xJiPgNi
	 dXddEz7Tp0HyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CBBA40448;
	Wed,  9 Dec 2026 15:26:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F17D2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:26:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 80DFD40360
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:26:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZPfUXR-g718m for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 15:26:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B84AC4043C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=phSNxNdI
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B84AC4043C
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:26:08 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71ad099391dso436711eaf.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796829968; x=1797434768;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KSaln3Ypcsc0HafoktxSPMdhrA22cjJZDULy9a4twTc=;
 b=phSNxNdI/UDRBVi4H4kfPcQvZHILgyjb8niWh2xrq5VPfsMGijU+9yVpINJUve8e5T
 3JbPQzHX9GWkrc8C6AtgJ/C9qjrHbLgCxt8zWmCfliQENdIev1207uksmocs2LBbjtys
 2iltF3bx849KGD8Ke8YP3xAGxxoBmDEsXDkoPSX0CyljudCrNbt8Pb7wXMqBLFAkGDPE
 R1NqDXVDe/DD/aX/8nCfvFoxLIAot162ng7oZZrtVTYL/whk6ss0fgBbhuwbD/Pua8EN
 FcUvJ7iMb5RDHKRBTSDk0pAaHbddp3LNN7NLgNGNWCIsrulIlGuO+H6kUZOIFPLWh9V7
 RU8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796829968; x=1797434768;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KSaln3Ypcsc0HafoktxSPMdhrA22cjJZDULy9a4twTc=;
 b=TVZcccSnOhMDBaSyWqt7x2K81TSpVqQenpIBoTDgfV5GXFIbOPdNgXFAkKN4JxD37e
 Yi3yjepmY1wpNwUIFmox8PGBcJfpWq8o3Rz4pggBMPUikgJmUG+zrLORJ262ISiILXHN
 d2bEAz+qHquhxzdKlewfC43DXx4UPNhNx2eiwtNw+2OEVFp+10lLDJ379GC595Vzdswm
 hOZZoq/bTP3nQIdgOh2Fl/+gSVvoNGpTug4/2+jVVzRo7n32HhPFzAKYSKdRwTz1KjvB
 IvRsfMnhYkDlJX1w9p4rdvtARYy/ICdzEt2SPUIpN6JPjnsZo9+YKMuqrPWD1e/RAcsn
 ZZbA==
X-Forwarded-Encrypted: i=1;
 AL+hErF9ey1197WhgSVYBXajJXO0EYZBYKyUdokFxRG3CPJCVntiBFJzqiRmgDkx9s8Gj9iCKoKqxec=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9F72NJ9RzWJoZXgzeMMvUnUvCVBEnwTVxkU4DYeXE+fO6xqLln
 lyFaYGaSXLRx29F+BXaFvKVilcB9SVDPtkrjFbyrG+JYdi4zr5qXbnQGght7ZuX3sbWRicEREf/
 3ULVV
X-Gm-Gg: AZFdTZfqmDAmXE/tvP64t6M/PLnYFhSSHfLhuW+Bw9R8Xf99iPhugy6gyE9nwLX9uxW
 Y7N2a9LZE6dII08i5Rcy7al6I3dwh8G8dE60hg084lCm+naGs1RJ/3EGIvcX+LVKKPbG4ueANAc
 fKaxxc3z4tBhMBbPp3MjEElRSLInihjL/k8oWWnlo5ZQARP5c95XMhQcK6YPaDkQ1JVYxnwo47R
 xE073BCEXzE+YGWthdCExv7EevMK+IGS8sCj/8uGAq4cDQQ/mXyrVuYsLJaUqznxD3ynxyFbobf
 Fv3tmFMJ9SX6PX66lhFTlA7kHPAqkG6X8ZlqC9hzsQVJZomMmVYwdCyx7vIuTGGI697zujBcHjH
 Is3KPppWixQ8h9/aTeGRs1YxsJTVRsaT3CDqc4ckXi1EJYLE1uBF/L9j7TEHstIt824HcFL+f5E
 dHUqd/i3LMJ5JFUgbErvifo4TyVxnyWBwMvMti96+tP6Pc4jscZVBGUkW2tKhiSstt0Z7vHDyXc
 6uySf/1YGtaEMw/PGsafL+u7sLLVZx9R+rUH2hWIBUFpr+V7eh0qBFCpnNEAHjkcfAEY/KilCqV
 p5HDkoMHHog+wNvPYCjwHg0mFSGrseE=
X-Received: by 2002:a05:6820:339c:20b0:71a:e7ba:ba09 with SMTP id
 006d021491bc7-71c29baf46amr1470344eaf.30.1796829967956; 
 Wed, 09 Dec 2026 07:26:07 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:da8:53d:8309:1726])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ac8fb7fsm2526709eaf.7.2026.12.09.07.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:26:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 14/14] test: Ensure ext4 file system is truly clean
 on creation
From: David Lechner <dlechner@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: David Lechner <dlechner@baylibre.com>, u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>
In-Reply-To: <32b48738-2bdc-403b-b711-cfd757f43be5@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-14-3cdf2e164297@linaro.org>
 <179677152464.2112139.10110521309960489670.b4-review@b4>
 <32b48738-2bdc-403b-b711-cfd757f43be5@linaro.org>
Date: Wed, 09 Dec 2026 09:26:01 -0600
Message-Id: <179682996108.2112139.338582172138931087.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1712; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=XHwc/ezf7X+h+RVOhJJ+8hAkbxCnLvh3PGfJ9lUyAjY=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGXMJ1uVzo0VnCob93jZdPKxSn6cMmB5dOYRkQ
 y2KI7h3URGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxlzCRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AUVYH/2nIBK6uYOFr9I69NGXvKyVWlyczj7ygq03nq9O
 T/P7W7tu1PQfzAZNJO2rIIvDUk0zfqMbWuCUddDIrIRzDBU9sWpqkKDOsHez2f1k1/CNnfrBZ2Y
 xV9S4kVgEuJVULsuAaJPQVCcXgE+M91UdtYBj1GC6h8IS8K+aM8odb0kOn384JZbCICtC7TfwSs
 hVgycnCQSjHeQixzSfOWF2OgVWKrtyjkQXNOdzwwsPj6Tly6dfPN0Vfr978FEcEEUISEg/PfEeq
 I6GL6TtrTT0jHduBlSdOwTt2yvq+NOHVq4VYebWJ5uKqq1jDz1DXZhKEgT5e6h+XD5rE1g2kNAq
 acSg=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

On 2026-12-09 10:32 +0000, Andrew Goodbody wrote:
> On 08/12/2026 23:12, David Lechner wrote:
> >> Force a run of fsck on the newly created ext4 file system to remove the
> >> orphaned file that is present despite being marked clean. If this is not
> >> done the integrity tests will fail as they will detect the presence of
> >> this orphaned file.
> >>
> >> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> >> ---
> >>   test/py/tests/fs_helper.py | 6 ++++++
> >>   1 file changed, 6 insertions(+)
> >>
> >> diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
> >> index d6e0f5e65d7..7bfc076f05f 100644
> >> --- a/test/py/tests/fs_helper.py
> >> +++ b/test/py/tests/fs_helper.py
> >> @@ -268,6 +268,12 @@ def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False)
> >>                                         shell=True).decode()
> >>               if 'metadata_csum' in sb_content:
> >>                   check_call(f'tune2fs -O ^metadata_csum {fs_img}', shell=True)
> >> +            # Cannot use check_call here as it will return an exit code of 1
> >> +            # as it modifies the file system. The -f is needed as although the
> >> +            # fs is marked clean, it is not really.
> >> +            ret = call(f'fsck.ext4 -f -y {fs_img}', shell=True)
> > 
> > Do we need the /sbin PATH addition from the previous patch here too?
> It is already there at lines 256-8.
> 
> Andrew
> 

This jumped out at me because in the previous patch we added an env=local_env
argument to check_call() for the fsck commands. Why not use the same way to
modify the PATH everywhere?

-- 
David Lechner <dlechner@baylibre.com>
