Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4C9606A335
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xjGbuz6V;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=robHGhUt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 062F480CA2;
	Tue, 29 Dec 2026 14:25:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wwhk4WaO1zNS; Tue, 29 Dec 2026 14:25:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 986D380C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554300;
	b=PQPdNsNEt3XRSd5q77j39Q7GSGPLuju2vhZMIq1D0ybD5mlROGfYW1n6xILx5fJ6OQ4s
	 2A6nI0awzpYr45J4lFahfwI8tI3icOAzXNiI3upWgki+e+fN47wBLFS/j3Peb+Uw+ip7K
	 xci0zc8g/vPeWQAwe1Bhy8spNavp0a1rZB9XGPif8VAIcPLnHgLup2Treif+CcxeOdmQx
	 ursSF/6CMMJn0lq4QP1/20Y9TmzEjZ3zjtW1bAAKyWHC08NRO4VKW+4db3VvDKtIsauNQ
	 C1THw6Tvl2edYWdXlSBLpD8ZsRnch4IjxitwXncWvgnbnK/NKSSwEVrXfGXFLhA4dpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gm261qsp53hCH0Yx/TjNSIG+hUxDkY/9j4dwSiY/VC0=;
	b=hS+xLuWKJ+uZoko/dAJ4nrSR97tx2W05v7deGFxCLk2SlNfQ4CQMdyEHt7lR4ZYaiH6T
	 tq/Vfa3gOy7H34DQi3xMWnI/7Suhr7Y+zwvehs5Y46Usbk2iQQo/NKX+f7jvF6c8/mscb
	 2fCYnUkEYoIEcfEOI4KWfFi3hidsiP5RYuVXWqu4KrvvZ8FiPs5KAgB40a0+lfDyVdqrf
	 DCaRIjzP5N8EuRlKDCa0d3Ac7IQIwqjGmzSRTvdrojDL6fvsWC/iRA12CuNkCxclPkTLc
	 nM3TVGNEVZrcQ6jj1Cgh5QbOPxYf3InGHfUjtPcrMy1mg9s21T4bxCxvSXhk3Zj6AjA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554300;
	bh=gm261qsp53hCH0Yx/TjNSIG+hUxDkY/9j4dwSiY/VC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xjGbuz6VeJ3R8wIi3cnee08VdxO7Ao1eCAB7tJTbmRMqi6YiGW6gy2C0edPg0mQZL
	 GRigWWOvV722exMe7KR1OcRmBSyoHAELPmnBEp2ILM9O8n+z3/hFiduu2WJ/3m/Gvz
	 C24zaK5OaRhJdzOnor4WrGv+QkE4ICFC/FDshjk82ISPauw8i47DRRD6y/2uHpsUYh
	 ZuPidt/5+G4mnEFInuV4vj2sLdEA8rnRCg997z9QDGmef+jKppGZtyH5qYbIuPd4J+
	 yOUka6IWgvbZhSG20NQObrDj6yubYkQfNwqgOWz9BJHTfz+AEcbHVJN1Fs4c74Qv1L
	 5vUPAQDVuL0Cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 986D380C77;
	Tue, 29 Dec 2026 14:25:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AFD63C4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 01124605CF
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bQzR_60lXRyM for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 03:11:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6D95D6068C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=robHGhUt
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D95D6068C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:08 +0000 (UTC)
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 64FB33FC55
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 03:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798513867;
 bh=gm261qsp53hCH0Yx/TjNSIG+hUxDkY/9j4dwSiY/VC0=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=robHGhUtWhsw4i97HZodR5LMMXoN3e/+C9iQcm6ijsSH+u9W3bVdaQphcSEHRFBCP
 KcxkzL+OocSn3Uvs4mJ7qBrUJ7W0REXRsKdtCeY47cbbftWFukasi7agnWUI5YJT1B
 ixdBpOj1fjc+J09Iq2GmzxKYbUZ1QtmxwTW8RcBM7XGkj8CYdEzJ+Ll2T2GnJ9rtkC
 6QNROB9iNfa7HHTw/gP5z41xPeRD5L385vMcmUDQmU1qW503gycsf2npyCclY7fLrb
 Mv1hggq6/eTEWbw4AOXzgugTfLPVRMepwBrEBqow4X9PaEzzV3K9xRw/1bzobBQARB
 XMjvf27C8wpgIP7k7h0NOHqHizY1BLiyVsFt7U3Pr3rpB3WOUSNpZAQ5+t6xUohfJC
 j207xq9OREK9QVPYJNtEO4Dao2xfLZR3ab59Hs5/Ygw8PBJbjhxy7PfBZ0UNN2dgEo
 H7maHXQsz4n4ACZ+I8tYAkDFo0MqdzUXT4JvaZzp/4q5krSVXmPid+tIacWVskN3Hg
 4ACHfvGpCPadkjJ6IxMbQ0zw6fBILh7SQhxhCZuyvYWT/P5ywypJ9/1jqtGacRGOh2
 yejsB/fA2GeCsQAW6DI1BJn4QlWP1J3YaiuFIj7SMAXt8l4nsP0Ve67SdlKkN9Wpfx
 8rif2Y9R0jHkF2d0yk1BEqjA=
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bc4d101c94so1955922a91.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:11:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798513866; x=1799118666;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gm261qsp53hCH0Yx/TjNSIG+hUxDkY/9j4dwSiY/VC0=;
 b=UlOV3mNIgTSlyW5E3EiNTbHvnLPTjksU2ZMo/Llks8sznbea0mTQbPVi18HjLkE5CX
 fBDPI70z67ZJMDeVcM/sbDIccoh/+7j7+NpuU0ae/CaT4ln4+9N3toGybbdgHEaHSLTA
 hfGePEmpbjgv+av1OVXVmMZ8aeq+tC1zpV5FEcxd92VtcpRuBukpfoBx2+IgRzo+2N5X
 YLK0ajJ/0YaIbnRJTztfI693maPZtprs6yRR2t9gfFx+yLXQTlfkglRKGke4S/VPqoVU
 llIeQAsbAswhjh0wneZauKr+JsHOURpNxeThVOka1ygatVYCFl3K1T/S3RxM4tDhz2jf
 ILRw==
X-Gm-Message-State: AB4q+uG3NgGSKPwUXyqBy6jbEygQDNZtV8biBemecIdvZgwwVIjxlXZV
 +k1UYRVRDHe9mzwr4o/BotZR9RV6j8HaOk8l2abxi6HfEo6vIpIrEQsrLjVfiHE6Gt8vV8kCAFr
 zLi+gvoYnp0xyZdt3LbJWuyAGerpPc3dWFom07aHXPkxSJZOdz9nB+Jc1QqdEXOKfC/wienEnKN
 Xs5DDhDRDFCxuQOdcP1A==
X-Gm-Gg: AZFdTZf3QoWs5iJwVu1QAXU00EFUQcedDd/neCy8Kf4dMkflJVBQ/tmIzfaABRR4Vvm
 +QKBHLh7ff/hpZ4Q6jhoeYJ17AndlSuw+MDovfPUD6jiJbD3H1CSzayzP5ogAgGj3Ph9lcvCWW/
 NN1tbFHtes/Ff7Eis2gDh9jYY1dU+7wif31lrb6OGlxOhYB8eQsJWQtVTgzTO//kICihakmbEZK
 T+XUo5TsLVoHg7W0odMc99wOPyGX4z6m7E1zEHNRwUG3yOvYIrMOv4E9lOAPsFV/jh+SzDcIPtO
 icmWWge8/LcyEpIdcMwdiMhji9NpyIzbZt0qclT2g5Xliu+WZrO2VX6HVFrFbxS/WDS3yhAS3lH
 fd7omSFxXPN3Ifw1XUCM6lUMD/YTgXxDCsihneiHF/PZJVqF8Ece12cx4BR/2Do3ibTsnfHCDop
 m6UxeI47HyXQJyOIspnhAj2Z3d62I2sUTTV67dBLfUOGVNtZrBSR96zN/xlhI6JjmWGEnCtKIpq
 PMPONLVYYumpufvN2c=
X-Received: by 2002:a17:90a:2ce2:b0:3bb:e7b4:5ccc with SMTP id
 98e67ed59e1d1-3bbe7b45eb8mr10643137a91.23.1798513865809; 
 Mon, 28 Dec 2026 19:11:05 -0800 (PST)
X-Received: by 2002:a17:90a:2ce2:b0:3bb:e7b4:5ccc with SMTP id
 98e67ed59e1d1-3bbe7b45eb8mr10643128a91.23.1798513865352; 
 Mon, 28 Dec 2026 19:11:05 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-d269-8bb1-43bc-a815-a9eb.dynamic-ip6.hinet.net.
 [2001:b011:3808:d269:8bb1:43bc:a815:a9eb])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628f8e7sm20938754b3a.48.2026.12.28.19.11.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 19:11:04 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Rasmus Villemoes <ravi@prevas.dk>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 1/4] tools: mkimage: make room in a FIT whose data is moved
 out
Date: Tue, 29 Dec 2026 03:07:48 +0000
Message-ID: <20261229030840.1382131-2-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229030840.1382131-1-aristo.chen@canonical.com>
References: <20261229030840.1382131-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With -E, fit_extract_data() replaces the data property of each image
with data-offset (data-position with -p) and data-size, and writes the
data after the FIT. It does that in the FIT as it is, with no room to
grow. The two properties take 32 bytes in each image, and their names
another 22 bytes, 24 with data-position, when the FIT does not have
them yet. Deleting a data property gives back 12 bytes and its length,
rounded up to a multiple of 4. So a first image of 40 bytes or less,
and every further image of 16 bytes or less, takes more than it gives
back, and without free space mkimage fails:

  $ mkimage -f small.its small.itb
  $ mkimage -F -E small.itb
  Error: Bad parameters for FIT image type

where small.its has one image with a byte of data and no hash node.
The free space which the first command leaves in small.itb does not
help: fit_import_data() packs the FIT, and without a hash node nothing
gives it room again.

mkimage has reported this as an error since commit abab733fc241
("mkimage: fit: do not ignore fdt_setprop return code"), which started
to check the return value of fdt_setprop_u32(). Before that commit it
exited with 0 here and wrote a FIT whose image had neither its data
nor the two new properties.

Usually the FIT has free space when its data is moved out:
fit_handle_file() extends it by an estimate of what the hashes and
signatures take, and by another 1 KiB each time that was not enough.
The failure only shows when what is left of that space is less than
the properties need. That is so for a FIT whose only image has a byte
of data and a sha512 hash: "mkimage -E -f" fails on it, as 20 bytes
are left where 38 are needed.

Map the FIT with 1 MiB of room, which is enough for more than 50000
images. fdt_pack() at the end of the function removes what is left of
it, so whenever mkimage could write the FIT before, it writes the same
one now. The room has to be available. Under a limit on the size of
files (ulimit -f) which the FIT with its room exceeds, mkimage is now
killed by SIGXFSZ and leaves its temporary files behind. It can also
no longer move out the data of a FIT which is less than 1 MiB short of
2 GiB, the limit for the size of an FDT.

Fixes: 722ebc8f84d5 ("mkimage: Support placing data outside the FIT")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 tools/fit_image.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/tools/fit_image.c b/tools/fit_image.c
index 74a6382e297..44f05cd3556 100644
--- a/tools/fit_image.c
+++ b/tools/fit_image.c
@@ -22,6 +22,9 @@
 #include <version.h>
 #include <u-boot/crc.h>
 
+/* Room that a FIT gets while mkimage adds to it */
+#define FIT_WORK_ROOM		0x100000
+
 static struct legacy_img_hdr header;
 
 struct fit_region {
@@ -723,7 +726,16 @@ static int fit_extract_data(struct image_tool_params *params, const char *fname)
 	int verity_extra = 0;
 	int orig_len;
 
-	fd = mmap_fdt(params->cmdname, fname, 0, &fdt, &sbuf, false, false);
+	/*
+	 * The offset and the size which replace the data of an image can
+	 * take more space than a few bytes of data give back, so the FIT
+	 * needs room for them. fdt_pack() removes what is left of it below.
+	 * fit_size, which is read next, includes the room. That is intended:
+	 * it limits the memset() of the padding below, so it has to be the
+	 * size of the mapping.
+	 */
+	fd = mmap_fdt(params->cmdname, fname, FIT_WORK_ROOM, &fdt, &sbuf, false,
+		      false);
 	if (fd < 0)
 		return -EIO;
 	fit_size = fdt_totalsize(fdt);
-- 
2.43.0

